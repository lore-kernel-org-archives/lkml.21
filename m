Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271699;
	b=LpGAJdMSP3CVVvPRebuuhqm5FcUap3UMXJqTI2dH3U1JRUm8jCvLXPtozGZ4i20YBha7
	 UMK/ZaYFcmmADb0JGgfDMZXzwjBiBDIQV/21NwszBQMrpmuoCdLAwObPYU6jAcOSaAX76
	 S1AwEyuzsBT4RRUGoDbuBfzlkdRZAsB0dtwd5WGOA/aSBTz2CCl2HVhf7bb2N0Ah9UcDA
	 mnXR77qkaehKNxV09XXUKaoG0B7higTf7cYzPxgAh1WWsODV9Ea5FJYV7kMoyGNfeJPQy
	 xY42VmqSSiEGHYXI0UQnmoi5AQXW3wnAx9QYZlRNzFfMD7/nLYTG1SxuKa7XawDRpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
	b=M0x7q7KywKGOvsG4uNB8qBcQ+4CqfRGJHyGhS0FH+tOOAYm/x/RdpNTCdEf9O40KCF64
	 JkhaYlXnBb1P0k9bMahHICYmKpBorxjBbAy13DeJ7Sfk4fqed6Ul/jvNbbbUhWQ0XPmiv
	 DMz68rUOUr54Mrwmp4gOhotjrl4I1TLWYkmvJM090AfONR5oXZzYBNcTYLAvwcMDbk57q
	 14FJkDf+mrT3ZTVfNDJ36+gkUkloyHhhvNq3vXCA2Jx9wjEikKS0l4R32x9q1aQCieFeH
	 VE5ixomrhuC/zVquiHt1ldzUzaPIi15L8l7kKod7LHqrsTuThqiv7wKP+Rbp5qlCztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pV32gd7J;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1066606A329
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1066606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pV32gd7J
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso33128185e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798271697; x=1798876497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
        b=pV32gd7JZBlAuOxWyr6UxCjept3NbaJm20spp2iRpF77HRznJfqsq3wmWXvHZP3lHn
         t7OXvDLF6qXrhSg1YhbhWzRcqBDXRDZKjjn3hNOxuMDEsVdNQWCt+MnFOytEbFrDHFCD
         yOVkjhgrDb5cBVoaqa5ixK3cm4q638En+PhOQUwKlUhc+p/Kvg6FS+XWtcwoFDgI3D25
         skWjZTeLpvlHVXjB8mYxzo/y4M0AkXX+jxfmJui45eP6gZg6yk42C2ondoF1X1ApvcSc
         /u1wPkx4DEh+3Bzu5GW2sA63C/vvtjU9tn0q4uwCj7s+VTrtNE90c54ta495T01MXQNj
         qkMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798271697; x=1798876497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=93JHsBe823Vuxh+vBKSipx0w6pVdisTWvdsQm1SvQwg=;
        b=L6LYPiLWkvQSzIeABJt6htQpHeqyXLaYx7rlCdtvzV7VJ8am/c+k0djWYBvusNH3qw
         62FClwgmk7Wxnv93Ypzjlqzav34lQyDlJZDqQDB04qyExSWviFu8no0dEMrRMaXVmwrc
         p1hGN9BUp7cMIWYlKrboKNjBa/fshj5dY2F4MnTEQLdeCy/xVgR9yJHcwRyDymdWE1aa
         WfGAAfKjvcz2mHeaamA+diRilqCXtnm5vQDbAMrL1R2zLYAITLYSbqcut5Idm/9+X/Fr
         BMNSwqOMrv/hlXKLChtontiw9q6b80/YQ0dIqCnnntQp2WPflFrAMTt8g+9A9Cp6t74U
         rr8w==
X-Forwarded-Encrypted: i=1; AL+hErF0TIrZX7AMEw1x5eIZ6cX4goacLxBLnmvYRpgr7a6MVb5MDIJpnvHg6CUku+CTnD0TCqaUhy7y97tVWtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj8uFDlW2DjJ1E3WNasMmDOhENeLXRb92UKnCgd1XKyNTt6BAe
	pvOdE4vvJmUdbtMQXrCDyc/t6oPcJfcyy9cc+RKBflIUG6Z8JmNuDUBg
X-Gm-Gg: AZFdTZfo05l6x7yJF9APxeSZZ4yr8MkoVzriOSappMcLz3NF5DWA0FkimD1uwthxqTm
	NsWj34hgik18Vt/xX7YPV70fpgFddmb+YDtHlaxF5BV2DuA1QOPeG4ACVmZdGN01yTUTM9Q+C+z
	OgYyqYiearbnRMKf1AAMGJGIG89lgEbvQWYlv+yQXwyQCxbF4w9gztoTlnHsZAPjOpF0JhvPzkY
	SNUlRS2Rqfjp341DudUtlpLQB4CPzklqdcvsu5o5hmu4n5MRKFmx06lZQL9nmDJAbyIMLUD22wV
	xd5Ut6jimTrHkVAYCrNpGGmL31qi4FjDn/65XfyqXAdfPYOx7nNE5+iuwKA+WnSdnp/kzQlVoI6
	7aeVY7vgHDiO8aNC0MODa4cB6LKWQZa9bOg+Fa5aq1i1RNv/rJoNXolwdYCzIAsI9eO9YaqkKPh
	7EEdoAl28WBYADjQ/Rk673LuGSgoJJ9LXNo0ZJWOf0XfJhcw3m/ch4vDU848t0l0sXtU6n2etCh
	UDsKNmRnhCLJAVOSySISGafAmfXqae0x1WH3WSDEvYq5uLOCp2OPiCMftsQKFvrthmgoP68gToM
	Me3AktkoRopCtVkV9C4ch3IoT3eypg5h7SRAiUk/70bh6LRV77R0FOl5giEmc8G+cIRtjiWG4zj
	rqQsI3FQBqPYDDUJFMc+SQoTkUu0aJhgMpSW4nhUDQtmG90u8/s6IrT3rl+2pTcBdnPDGNQZTXW
	PbMOqbCZGKojym76FmBvGosnkxikaFsFuQ4w2FssA8tubhHLguNmMx7MY=
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr214464735e9.15.1798271697212;
        Fri, 25 Dec 2026 23:54:57 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm396521875e9.1.2026.12.25.23.54.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:54:56 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
	ntb@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] selftests: ntb: wait for the MSI before checking the count
Date: Sat, 26 Dec 2026 10:54:45 +0300
Message-Id: <20261226075446.55545-2-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
References: <20261226075446.55545-1-kaynak.oguzhan0@gmail.com>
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

msi_test() triggers an interrupt on the peer and reads the peer's
irq<N>_occurrences once, right after. The trigger is a single
iowrite32() to a memory window, a posted write, and the interrupt it
causes is asynchronous. Nothing orders the read after the interrupt;
only the time read_file() takes to start cat hides this. When the
interrupt is later than that, the test fails with "MSI did not trigger
the interrupt on the remote side!" although the interrupt arrives.

Seen with a virtual NTB device in QEMU, in about 1 of 40 to 70 runs of
the script, more often on a busy host. In a separate loop of 96000
triggers, 175 interrupts came after the first read; none was lost. With
only the MSI part of the script, in guests running in parallel on
qemu-ntb [1], 9 of 300 runs failed without this change and 0 of 300 with
it.

Poll the count until it changes, up to 100 times with 10 ms between the
reads: about a second locally, longer when the reads go over ssh. An
interrupt that does not arrive in that time still fails the test, and so
does one that was already counted twice when the change is seen. A
second interrupt that comes after that read is not noticed.

Written with an AI coding assistant (Claude).

Fixes: 76ab785e7396 ("NTB: Add ntb_msi_test support to ntb_test")
Link: https://github.com/oguzhankynk/qemu-ntb/tree/v1.3.0 # [1]
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 tools/testing/selftests/ntb/ntb_test.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ntb/ntb_test.sh b/tools/testing/selftests/ntb/ntb_test.sh
index 020137b61407..321fe0603169 100755
--- a/tools/testing/selftests/ntb/ntb_test.sh
+++ b/tools/testing/selftests/ntb/ntb_test.sh
@@ -455,7 +455,14 @@ function msi_test()
 	for ((i = 0; i < $CNT; i++)); do
 		START=$(read_file $REM/../irq${i}_occurrences)
 		write_file $i $LOC/trigger
-		END=$(read_file $REM/../irq${i}_occurrences)
+
+		# The trigger is a posted write and the interrupt is
+		# asynchronous: poll for about a second (longer over ssh).
+		for ((j = 0; j < 100; j++)); do
+			END=$(read_file $REM/../irq${i}_occurrences)
+			[[ $END != $START ]] && break
+			sleep 0.01
+		done
 
 		if [[ $(($END - $START)) != 1 ]]; then
 			echo "MSI did not trigger the interrupt on the remote side!" >&2
-- 
2.34.1

