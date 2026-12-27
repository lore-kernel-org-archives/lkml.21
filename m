Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390891;
	b=nlB6bJbykQw25D2Q5Fat9/t9AFWZmobBnHIHLF5UAXDbyyfhT1jzs7mlrOQsmUrHTs+s
	 5Yc5uckI3jlSWVSlRmAzWib5ThQMiKys/mRZHNhaXFA9Dyb6JSw8hanLcnjmXJxdsdAHD
	 aPwLthSD3N7DdOXLzg1NvVKZqUVmN9JV1Fhi8IBALH2f2W1BTahFK8nl1WbuHsQn1u35u
	 ARaF+jM7wGStIoA7LDVy6GnG19SupRIveWTY/GQ12Frpr+HbM/NfU/dfJ9toOzEHqP4uM
	 tmiH2cLEsjTRfd8WbZuDFO30RtAvO3x5PsFeHqh2eZ14g77e5EWmOVaudH/+IeknBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
	b=MG58rNO40Y2cpzP25qvh/7Flp3Mqgi0MpPlXMpLMXce9GrFQsr8o50aAcZrSTytxWHCi
	 3dNvFeT9LTChtFE9N/YmW1SpQztgVt0B29bALm37R8XYpIgNlcDGuoiIFhtnaghCImFsE
	 bpwhPXj7jMcyU3Pl9bV1kVtfcdfUw/2D0IvWK/CsVORKj/MnCa2LkAfUWgHEwgiGNIatT
	 fgjY6NfoK4pbQE3Ip4wmgNBN9r4KSIKiyFW/OY/ZcVhKVNQg9V6BiLI7W9RpwAegpREeS
	 eLEqY/AYRxeBDg+4RhnZ4dI2HXvJ9ki/gn7p3dlsr6v/wWyUIsoeiyeDdEQ7tvOAkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVdWlC1P;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822EC606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVdWlC1P
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso2127120a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390891; x=1798995691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
        b=TVdWlC1PQ45oSr5oIIlN6sovnj6U67n8EwdjyzIg4Ta/Rx03VqzM+LQfz8ggnIfnNh
         xERdcYYdNJ94lgm+m7MbS/qV2iUgZ7IzYJVd7+xooV1/CA4UhBpa6ElZW1NSzWjnYIOo
         L+d+m4QYKpjwHl6855xWWM2ozAlv6kqxczakXSKEogIjlXCId3L9K7e4UuLpmKEGh8r5
         efMK0FOV+SaItz7ltR+0tMr/AuvzWM4JXHwhn7JAEV6jgt4wiGFCAJMba8IYPvmr/6L6
         Jng/SREfZ3fteGPqXQmXMFGHxAVap0A8L0lmaAxKUz/PwoKYUznzgl/sijVY9waElgjR
         gp3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390891; x=1798995691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMC0dr0jBcVbQ2j0lGw9YnuKALzv039pa0hce4X/fGw=;
        b=r+jsf9LV7p3pPvQ5jaWA/Xm8ilSPCm7XzJwTZR9Nxeaw94bK9zrxZVsDFyLGnHzjqH
         h5uKyg9X694xlIpyxBPk2W5eOJz3MrkJK8OtAQFzxlUOlIPNwj6+cmEDaeFrBqk/6PA6
         X38EsA9PzDPT3TeOGbKygXJEHrjWleV3eVX3sPjUSr7oHN9Rk5YJ9FcNAJT/8Y6641wy
         /Ws8nITfd6B8JtJMqqWWpU3Bad0KNPSHx74H26FmuBvNbl8l7AHmWeKZlRp++6kP6hoc
         8yuAmPW1qdZc+CB3f2aH9Hhn3K+AxdQnScCAs4tlnQUGwnsiIutJRRPG48lhpuqS3WRU
         +U1A==
X-Forwarded-Encrypted: i=1; AL+hErGGVUpykCXYBls/Nx806C4dnI9ndi3LKtsyJk0obVHK7y2G7HQ790MfkeFzQkNiFw2JQCgls8VGORHIIEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQQBEVIlEtuj5FzPqGAIkqKsD3yez6iMrBwO2xih60/U/dhhLS
	kkPS2v1vHRVOhjkDu0dPNe4lujYS6aGOKJJ1MKHUNxo1tjNN1wl1EQVK
X-Gm-Gg: AZFdTZewtHBgmM+9UD60HCAlc0a9Bu34KhunDt+X9S1T6qbJSgcinejPlPk6csB1WCf
	DAArED1IZ65tVBEgTN/xh1YTdCPItVZ0o0TeQlaTKaDAEvtK9egYyxOoJz+YIuKGVMjvH9dNSjH
	LhfqeJMTS2O5A5q7oZrCLDDy2AdIwqgr61QAtp/BY54PxHIMOpvVT7oD85hZEOKgZAE1n9nPlcK
	gJmdG+doPHqQOqD//AB7mf6dUcSZSxss2g6JrOSo5SH3VV/kuaFBvv1EFp/G77zn+K7Df1IWBxP
	DQCPXR9dsAql3tEEdhKdYEkMLBjnWpp26GwOIAyKCbeHZY/xdK/IWba7lWs1tTCATfdFh8HKM1S
	Vr/VwU/GZasiDPtUyrXIdZTapO7Rfu5Hy7IJZm4JxXMbcsqZVJ01Gel1yF5Pat2wc2MuWdn1jQf
	iwk06dDyZsy7COupqTCMqIz9SRHSNeED5g6Rwpa80G92Zz/RMEiJrXWydcGxOkZ9rp8H7CR9mQq
	UaN2j2rVzaA8c/JnY2I7WAU2X0XJAPUWkKFlYQeJ/bpPL7h8oIBaJU2Vwis1KbmEAxn+6R/a8xh
	YNqsMgN6jmCbaCQ3KIEnFTW7rPW0jq+6kO7sxbvXecnPSIMessnIME8+Z1/slEfxGmi/oatZObL
	rsg9WmW9s9+Fru5t0p5gA//YzP52oxm+2yqiw4XVF5Ym3saUs52JTrE57GKJArgP2Aw==
X-Received: by 2002:a17:90a:d88c:b0:3b9:5cd4:1ecd with SMTP id 98e67ed59e1d1-3bbbb456e37mr13338957a91.37.1798390890889;
        Sun, 27 Dec 2026 09:01:30 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:30 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/14] rcutorture: Check console diagnostics after in-place reruns
Date: Mon, 28 Dec 2026 01:00:55 +0800
Message-ID: <e6a0555196ce82ab22cc570965d3bc7b51675158.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

An in-place rerun can leave --buildonly in the original log.
kvm-find-errors.sh then skips the new guest's console diagnostics.

Check those diagnostics first.  Report a build-only run only if
there is no console log.

Fixes: f121fbbdafeb ("rcutorture: Permit kvm-again.sh to re-use the build directory")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-find-errors.sh         | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
index 28981007465b..3c87c1974ff5 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
@@ -49,17 +49,16 @@ then
 else
 	echo No build errors.
 fi
-if grep -q -e "--build-\?only" < ${rundir}/log && ! test -f "${rundir}/remote-log"
-then
-	echo Build-only run, no console logs to check.
-	exit $editorret
-fi
-
-# Find console logs with errors
+# In-place reruns can leave new console logs under an old --buildonly log.
 files=
-for i in ${rundir}/*/console.log
+have_console=
+for i in "$rundir"/*/console.log
 do
-	if test -r $i.diags
+	if test -f "$i"
+	then
+		have_console=1
+	fi
+	if test -r "$i.diags"
 	then
 		files="$files $i.diags $i"
 	fi
@@ -68,6 +67,11 @@ if test -n "$files"
 then
 	$editor $files
 	exit 1
+elif test -z "$have_console" &&
+     grep -q -e "--build-\?only" < "$rundir/log" && ! test -f "$rundir/remote-log"
+then
+	echo Build-only run, no console logs to check.
+	exit $editorret
 else
 	echo No errors in console logs.
 	if test -n "$editorret"
-- 
2.43.0

