#!/bin/sh

PKGNAME=squashfs-tools
SUPPORTEDARCHES="x86_64"
DESCRIPTION="CI probe for non-interactive dependency installation"

. "$(dirname "$0")/common.sh"

[ "$auto" = "--auto" ] || fatal 'Expected epm play --auto'
epm assure unsquashfs squashfs-tools || fatal 'Could not install unsquashfs'
epm assure tree tree || fatal 'Could not install tree'
command -v unsquashfs >/dev/null || fatal 'unsquashfs is missing'
command -v tree >/dev/null || fatal 'tree is missing'
