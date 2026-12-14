Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273029;
	b=aw/2Wu0I0/bDMPmpO1aMz0k02w4SDgLGJELFDQh8Woew17eSIFIl0Wr1HLbWWmUHoSoc
	 iBXM9QRENveEIj6UvnQ5VpRY69LwdsVR2ALGLTY2qVLxMXcHMa/OJNVfne1G5aUrK0tj1
	 Gnc1ZHSAaaZGaCa6P+zmx/F+zVvUgFbPu5HulWo5kclFnp/X1PQ7elBnjjsRL+nLwHCBw
	 IpfE55hdpnKsXQ4w3D2e7gb4+F9l6m6Mubz/Jatr6W63hHOPwoU+RBXLJ4qznXopy6qw3
	 LJ1ZSJ79mZ7o7cgzFLgNiqdCzV2oZbLt3he/0jydxSEMqQfDOy3pAQqJs3bkd1M40gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
	b=XaGY0T7VfosRtlUikAub+gmZZW0vJUfbf1TDxB36VC5TzP8SyTDI+h1qgIQ/1E1Rn7+p
	 IIHwDypRLncPrPUutsHEXdwm7dhsNxzNHEiEbPOI3YhsZ9mzcpwDOuyAebhHXPoEjAeCT
	 FM0JQJr2ynpzBJGw6ri9p+AV6q/EXaOmmgj/Dh356V5aFnFahA/ALM8LpykfPP+ZkrP33
	 6pFZJMqVrUbuhTjNvcljRtUd6+Q55++WPMRjpjdT41bC5/xGKkCmq+xQ4as8Lr/YWfrmZ
	 CHXoIwQq5xbq6Q3roOdL7E8BhUrkraioCx4lsI0GBVGUv6LqIYRFey23eFyLsPciCbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mU3g+zT9;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B184260A382C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B184260A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mU3g+zT9
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so2716535b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273028; x=1797877828; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=mU3g+zT9CJZsdCXx8K9FxrV0W3NNCJsmGExt/IJ0WcxiJki/j9TaXIcBvxagWRuewi
         IOOLwx3gGGgJQyylHA2+B+C87/2h2Nkx+wuKBIRGlNcokKOL9Pm9hnB/lZcCZYMGj3lj
         1sIIaacx+xrrq/PISetHpnboOtvFuGfzB15wpYcd0v125juGEBW3rSOvYbn6McS3jchc
         waMpafoA9HA/wVgFUd93LuX7np/iLxWF5JlxJxBD1jOv7hyNQvviicMPHB9Y5K/QMOIn
         /NLq6w4Vkhy1kxk/j706uIcPtXVgdU0HMPH36cmUl8hfRGkNApoVEchxgkALlI71SWYB
         VBjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273028; x=1797877828;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyUTqxLx8elpKd2CFDfuY4tOma+2a3f+IeeVzMyVzAA=;
        b=Z+8CJ/tbUWXfOhT92ujzpoQnN81t+2D7U9e7IYn736SGprYBhyulmyMciS2LYsp/Kq
         eYNLmbbpe0SpM8bDelD92c4jCRZwkPCVebhJtc0uo2B51bQd1XEpUq41vvFqtA3cUC1Y
         DkDDMRoigf0S9bqsTODX12Nywgy2ZU1Y0N9Ft+I4gSrQCRrUsMvuH1Zd7eD6SNxbb7By
         G/sJd6h8RrJFqyjFuGQgDEBqvn5LYe1DMc9/PKxrXjRUZL3nbutfJPGl7N00nszcGAgf
         kGFQ/J6Ww1DIj4xKX4VX0dIE8COkabDKW9Fu+F4v4BPFnA+Os5K+3tqI7NsHzqjqnyCv
         2wVw==
X-Gm-Message-State: APuU4Z+GuTO7XTE5pMeNQimyxFKxAXR5qCf00L5hcl8TAaotWbPFogho
	vD8g/NoHZXoKaX7CKivovKnLSOHZIHO4kmxBFIl5i42wBekKCl092BItI42HGJ843LdvEaXXG29
	XJThdu55kmdwg7jkAzTojOXFiH+2t/C+YMAw4zmr0gcNNOkIkzdloJdWopSpA3EkOy/GhDPd6Up
	l+2Ts12s4lXCNt/MOPFoaJsvDaAbguBFH7itf6ON1vohnh4jWQEDi78D4=
X-Received: from oigu19-n1.prod.google.com ([2002:a05:6809:5d3:10b0:4bf:8346:d667])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1527:b0:57e:c958:59a0 with SMTP id 5614622812f47-57fedc7bc4amr7508854b6e.46.1797273027260;
 Mon, 14 Dec 2026 10:30:27 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:28 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-10-dmatlack@google.com>
Subject: [PATCH v2 09/18] selftests/liveupdate: Run tests in subdirectories
 from run-vmtests.sh
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Make run-vmtests.sh also run every test defined by a
<dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
added without changing the list of tests in run-vmtests.sh.

Replace slashes in test names with underscores when naming log files,
since such test names include the subdirectory.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/run-vmtests.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..20e2bfb8f875 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -22,6 +22,13 @@ TEST_NAMES=(
 	"luo_stress_sessions"
 )
 
+# Tests in subdirectories are described by <dir>/<name>.vmtest.sh
+for test_def in "$SCRIPT_DIR"/*/*.vmtest.sh; do
+	[ -f "$test_def" ] || continue
+	test_def=${test_def#"$SCRIPT_DIR/"}
+	TEST_NAMES+=("${test_def%.vmtest.sh}")
+done
+
 function usage() {
 	cat <<EOF
 $0 [-k] [-o output_dir] [-h]
@@ -73,7 +80,7 @@ function main() {
 
 	for arch in "${TARGETS[@]}"; do
 		for test_name in "${TEST_NAMES[@]}"; do
-			log="$output_dir/${arch}_${test_name}.log"
+			log="$output_dir/${arch}_${test_name//\//_}.log"
 
 			printf "  -> %-8s %-24s ... " "$arch" "$test_name"
 
-- 
2.56.1.987.g2ec0ab4260-goog

