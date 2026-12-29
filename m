Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548554;
	b=pshPTAyaskvk7lLu5E8jO/pKszaxs6NqlwBzvttHxSXzIB8pttvb/Hp9HfYSFuUh6t9T
	 IJqREzEwxm2VE7gB/qPTuNoooOYOFNbsM5l6kISqQKS/g+1ChdI8h/MsyKrts0SRdkhBK
	 FW/6d3unwDKANWI7TdHWBRAplD3c00WA3ELRkxlaF0JJGiSRzC478OPjHFE4xoImF5ni+
	 a0NQrMfXEqzrUiHr+2Cyj5XXQCHCaaW1AFrk3FoSqgUKvKA+o+qlgJUl5NqwJB2WK4rzT
	 /gr2aMfMMMxEs6BmoTVM4o9B47v4Cy/nKPW3KraBuYldLaHSbEanaqxlUzjJEBkR78g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
	b=4EmE+g6NUa+zcbZ3ATk6qna80EU802CvqSUjP/H1ptevfm0RmqEMOJeOPzJpZkkkJOS8
	 W3+rm1hoI81xt1m3TMPaMueJzW3l9Mjd4SCquzI344sSlkIl2EArkDk9FwfL1ZJpx1Mg+
	 h1JWaUFj6o3WsDWkZ7c46YHezZiuWCjD5JG16K+kWrXnZZx2MoqPXPtQhNP58R4Fuzcg2
	 +Nxy7tnAJdElutR3liuS7jghjzCATU8IafUdvxYInvXFJE1d1HGk83U1yThww9DofXEbC
	 vBU5Eu/7DUS2AxBlakRIEOkY01dbfImHcmrHIpz2K/COJx/8WCY2WSppe1IlzE+08DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4ObuiuH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50D0606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4ObuiuH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3753920f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548552; x=1799153352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
        b=S4ObuiuHEAfGH2nbB2WFGs1TkNYR/hN1FA4B6OUGfksCizHiQpyhkMhlAlewulsWVN
         E6R+sIbqMBiIFNI3PISzQc1bX5w19pkL/GbayPpRwJGma3Wv94/b4ic3QqsIr1xf+HtT
         UbVuOKmRZTUu7WiS+ItlJH17TnEB+B6chIA8j6P6u/N5fS1btwYaEhQrazogwTEw20Vp
         z8ugLPZkUR0ZDxzvp0qH5L7hLpsdFRT/5qORV55/PxuLQFV+LiUInPNRy74jf2c5J09h
         sn89OlS1lWJrW6lSfFOXWOkunt6LOaetsKu2rOLJQKTX7Fvp3GPomNVLXeUPKNS9wUhU
         bRDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548552; x=1799153352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfiI/dN/0XfkqLfYt7Yb3wNtbKeCcJuW/KaopwsBE64=;
        b=2t5ZBVVoPjNp+8wYyIzSiQs/jrr66xYGom6RRjF1vIossyfbMizX85475LDXgxK4Wc
         if3b/QqxeL+TMqsPuKqUWfjrf18nzM4xCnaYk445OlvZ9tUC7aw0dYDbYwKeXmsyNXnF
         PVLhf/w3TW42ImthfANxf2LMkABfmEgXweo6DO98kz74dFkckhJiZY5hnPqE8Ksfmf5K
         1Yy2GJfC1/ohGtXjv0ZhcXy06a5SuZtpfJMX6gU3D5PrG3aVQoVpNCtOwRnss+Kn0izU
         JC+468T8hbpaPOgECu1NDY03fqzfZLpUNNR9ptisDejh2sdzeoeGcoEW6rcMvez6tP/Z
         9odQ==
X-Gm-Message-State: AB4q+uHoh1HzvwjRhYkKwshdcLOu3XQuvp4AZ+kuuFLd6oSwl1RfHmCd
	80wkndXAECo/YqIR3GbdPFDQdBhThgyCsZF74ITR6xQgZSXdbnIHgsD9BQ/FpA==
X-Gm-Gg: AZFdTZd2vE9zldq0Efq77mcAu8J/EMgjxOAH9w73ayECXWlQqGuJDbNltn0FQq6roGO
	BlM60c7pG31QJmgEZLzmeL/bN689kzYGNxSaB28Z9h4h8S9p4sndXho80++nQsIoLSlnbOyMa96
	047+NqHK5MRU7GjlVwCQzNWZmjpkb2k5CLEdzSJXE7dYOZ/eiE9m0LXWJioKdDiIB9ZjK+s618Q
	vBA86Gzdcz3JUSMq0WVQ+FBndN9CT1SApr/GtygeklP74y8kzXCoIECRcfhV8l8aQjvee2ZaAUx
	kks0xQTc6Iz8IsFR1iFoytypMgMlT8gAAafhK/7iq843aIIHyB4xdK2P2/4IEVHUNzqhmKuJHZ8
	Ibp5KmQUxP/UHrmx1cHPFyEgVLJxADaImT+v9q0wiQOFD9FpNJvODslU2q6pA2jTtHKfWevOq1s
	UXNBciVlwLqMaO8MPG+WPK+QgL1EXaPXlDtr3T7wxyjWsMvwahkU1XwNDPxIjcIo7U8QxXmg/S/
	8cEdxnRm1A+Qyi3DK5HNUxEXtBbfIcq5iopJUxLOafxoDihvF42RXlUdX0cKIPh3TcFjSqSxHWg
	r6HOhYcvtIM1TUczdT6Qd+nXpuzwjQh4m04jeXu0JQ81fXta9FmTJx4M
X-Received: by 2002:a05:6000:2287:b0:4f1:5b83:6e21 with SMTP id ffacd0b85a97d-4f15b836ff8mr16226791f8f.2.1798548552147;
        Tue, 29 Dec 2026 04:49:12 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:21cd:def0:a01d:d2aa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm64082912f8f.23.2026.12.29.04.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:49:11 -0800 (PST)
From: luca.boccassi@gmail.com
To: linux-kernel@vger.kernel.org
Cc: keyrings@vger.kernel.org,
	brauner@kernel.org,
	dm-devel@lists.linux.dev,
	Luca Boccassi <luca.boccassi@gmail.com>
Subject: [PATCH v2 2/2] selftests: update dm-verity keyring to account for mod unload
Date: Tue, 29 Dec 2026 12:47:58 +0000
Message-ID: <20261229124831.1309521-2-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229124831.1309521-1-luca.boccassi@gmail.com>
References: <20261229124831.1309521-1-luca.boccassi@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luca Boccassi <luca.boccassi@gmail.com>

Signed-off-by: Luca Boccassi <luca.boccassi@gmail.com>
---
 .../dm-verity/test-dm-verity-keyring.sh       | 130 ++++++++++--------
 1 file changed, 75 insertions(+), 55 deletions(-)

diff --git a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
index 792449d356cf5..f7fe996d9193a 100755
--- a/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
+++ b/tools/testing/selftests/dm-verity/test-dm-verity-keyring.sh
@@ -3,15 +3,15 @@
 #
 # Test script for dm-verity keyring functionality
 #
-# This script has two modes depending on kernel configuration:
+# Run each mode on a fresh boot. A sealed ring survives module reloads.
 #
-# 1. keyring_unsealed=1 AND require_signatures=1:
+# 1. Default: keyring_unsealed=1 AND require_signatures=1:
 #    - Upload a test key to the .dm-verity keyring
 #    - Seal the keyring
 #    - Create a dm-verity device with a signed root hash
 #    - Verify signature verification works
 #
-# 2. keyring_unsealed=0 (default) OR require_signatures=0:
+# 2. Pass "sealed" to test the default sealed, empty keyring:
 #    - Verify the keyring is already sealed (if unsealed=0)
 #    - Verify keys cannot be added to a sealed keyring
 #    - Verify the keyring is inactive (not used for verification)
@@ -29,6 +29,7 @@ DATA_DEV=""
 HASH_DEV=""
 DM_NAME="verity-test-$$"
 CLEANUP_DONE=0
+DM_VERITY_LOADED=0
 
 # Module parameters (detected at runtime)
 KEYRING_UNSEALED=""
@@ -89,6 +90,8 @@ cleanup() {
     if [ -n "$WORK_DIR" ] && [ -d "$WORK_DIR" ]; then
         rm -rf "$WORK_DIR"
     fi
+
+    unload_dm_verity_module
 }
 
 trap cleanup EXIT
@@ -102,9 +105,11 @@ find_dm_verity_keyring() {
     # The .dm-verity keyring is not linked to user-accessible keyrings,
     # so we need to find it via /proc/keys
     local serial_hex
-    serial_hex=$(awk '/\.dm-verity/ {print $1}' /proc/keys 2>/dev/null)
+    serial_hex=$(awk '
+        $8 == "keyring" && $9 == ".dm-verity:" && $2 !~ /[RDi]/ { print $1 }
+    ' /proc/keys)
 
-    if [ -z "$serial_hex" ]; then
+    if [[ ! $serial_hex =~ ^[[:xdigit:]]+$ ]]; then
         return 1
     fi
 
@@ -132,7 +137,7 @@ check_requirements() {
     fi
 
     # Check for required tools
-    for cmd in openssl veritysetup keyctl losetup dmsetup dd awk; do
+    for cmd in openssl veritysetup keyctl losetup dmsetup rmmod dd awk; do
         if ! command -v "$cmd" &>/dev/null; then
             die "Required command not found: $cmd"
         fi
@@ -148,23 +153,30 @@ check_requirements() {
     log_info "Using OpenSSL for PKCS#7 signatures"
 }
 
+unload_dm_verity_module() {
+    if [ "$DM_VERITY_LOADED" -eq 0 ]; then
+        return 0
+    fi
+
+    log_info "Unloading dm-verity module..."
+    rmmod dm_verity || die "Failed to unload dm-verity module (may be in use)"
+    DM_VERITY_LOADED=0
+    if keyctl rdescribe -10 &>/dev/null; then
+        die "KEY_SPEC_DM_VERITY_KEYRING still resolves after unload"
+    fi
+}
+
 load_dm_verity_module() {
     local keyring_unsealed="${1:-0}"
     local require_signatures="${2:-0}"
 
+    unload_dm_verity_module
+
     log_info "Loading dm-verity module with keyring_unsealed=$keyring_unsealed require_signatures=$require_signatures"
-
-    # Unload if already loaded
-    if lsmod | grep -q '^dm_verity'; then
-        log_info "Unloading existing dm-verity module..."
-        modprobe -r dm-verity 2>/dev/null || \
-            die "Failed to unload dm-verity module (may be in use)"
-        sleep 1
-    fi
-
-    # Load with specified parameters
-    modprobe dm-verity keyring_unsealed="$keyring_unsealed" require_signatures="$require_signatures" || \
+    modprobe --first-time dm-verity keyring_unsealed="$keyring_unsealed" \
+        require_signatures="$require_signatures" || \
         die "Failed to load dm-verity module"
+    DM_VERITY_LOADED=1
 
     # Wait for keyring to be created (poll with timeout)
     local keyring_id=""
@@ -180,6 +192,7 @@ load_dm_verity_module() {
     fi
 
     log_info "Found .dm-verity keyring: $keyring_id"
+    keyctl rdescribe -10 >/dev/null || die "KEY_SPEC_DM_VERITY_KEYRING not registered"
     echo "$keyring_id" > "$WORK_DIR/keyring_id"
 
     # Read and display module parameters
@@ -191,24 +204,6 @@ load_dm_verity_module() {
     log_info "  require_signatures=$REQUIRE_SIGNATURES"
 }
 
-unload_dm_verity_module() {
-    log_info "Unloading dm-verity module..."
-
-    # Clean up any dm-verity devices first
-    local dm_dev
-    while read -r dm_dev _; do
-        [ -n "$dm_dev" ] || continue
-        log_info "Removing dm-verity device: $dm_dev"
-        dmsetup remove "$dm_dev" 2>/dev/null || true
-    done < <(dmsetup ls --target verity 2>/dev/null)
-
-    if lsmod | grep -q '^dm_verity'; then
-        modprobe -r dm-verity 2>/dev/null || \
-            log_warn "Failed to unload dm-verity module"
-        sleep 1
-    fi
-}
-
 generate_keys() {
     log_info "Generating signing key pair..."
 
@@ -781,17 +776,9 @@ test_keyring_inactive_when_empty() {
     return 0
 }
 
-main() {
+test_provisioning() {
     local rc=0
-
-    log_info "=== dm-verity keyring test ==="
-    log_info ""
-
-    # Create work directory
-    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
-    log_info "Work directory: $WORK_DIR"
-
-    check_requirements
+    local old_id
 
     #
     # Test 1: UNSEALED keyring mode (keyring_unsealed=1)
@@ -803,6 +790,10 @@ main() {
     log_info ""
 
     load_dm_verity_module 1 1  # keyring_unsealed=1, require_signatures=1
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" != "$old_id" ] || die "Unsealed keyring retained"
+    log_pass "Unsealed keyring discarded on unload"
     show_keyring_status
 
     log_info ""
@@ -822,16 +813,11 @@ main() {
         rc=1
     fi
 
-    # Clean up devices before reloading module
-    deactivate_verity_device
-    if [ -n "$DATA_DEV" ] && [[ "$DATA_DEV" == /dev/loop* ]]; then
-        losetup -d "$DATA_DEV" 2>/dev/null || true
-        DATA_DEV=""
-    fi
-    if [ -n "$HASH_DEV" ] && [[ "$HASH_DEV" == /dev/loop* ]]; then
-        losetup -d "$HASH_DEV" 2>/dev/null || true
-        HASH_DEV=""
-    fi
+    return $rc
+}
+
+test_sealed_empty() {
+    local rc=0 keys
 
     #
     # Test 2: SEALED keyring mode (keyring_unsealed=0, default)
@@ -843,6 +829,8 @@ main() {
     log_info ""
 
     load_dm_verity_module 0 0  # keyring_unsealed=0, require_signatures=0
+    keys=$(keyctl rlist -10) || die "Failed to read .dm-verity keyring"
+    [ -z "$keys" ] || die "New .dm-verity keyring is not empty"
     show_keyring_status
 
     log_info ""
@@ -855,6 +843,38 @@ main() {
         rc=1
     fi
 
+    return $rc
+}
+
+main() {
+    local rc=0 old_id keys reloaded
+
+    log_info "=== dm-verity keyring test ==="
+    WORK_DIR=$(mktemp -d -t dm-verity-test.XXXXXX)
+    log_info "Work directory: $WORK_DIR"
+    check_requirements
+
+    if [ -d /sys/module/dm_verity ] || find_dm_verity_keyring >/dev/null; then
+        log_skip "Existing dm-verity module or keyring; need a fresh boot"
+        return 4
+    fi
+
+    case "${1:-}" in
+        "") test_provisioning || rc=1 ;;
+        sealed) test_sealed_empty || rc=1 ;;
+        *) die "Usage: $0 [sealed]" ;;
+    esac
+
+    deactivate_verity_device
+    old_id=$(cat "$WORK_DIR/keyring_id")
+    keys=$(keyctl rlist -10) || die "Failed to read sealed keyring"
+    load_dm_verity_module 1 1
+    [ "$(cat "$WORK_DIR/keyring_id")" = "$old_id" ] || die "Sealed keyring replaced"
+    reloaded=$(keyctl rlist -10) || die "Failed to read reloaded keyring"
+    [ "$reloaded" = "$keys" ] || die "Sealed keyring contents changed"
+    log_pass "Sealed keyring and its contents survived module reload"
+    test_sealed_keyring_rejects_keys || rc=1
+
     #
     # Summary
     #
-- 
2.98.0

