Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798851940;
	b=CFtD43NqWimo/Z9v/V+OHxcRWtgDXRc6wYbfb6b3EkjgdM0H0uVDet1Rv0lkdqEEI2LH
	 l1ovZsRDWl+nJmBXuYdBSLY3vnXJZPsuF5dE816exH+g4a1tclGfoYDfR/SqshJcEmGrN
	 dLNyI+yhWyMyB8kohSLLkp4A6YkOhz6bN2FgaMwCta6al57YRykWluIY311fhw+7XMAAC
	 TlRcFIZcRPyy6EPtDOdpN1eyGNjgtuVLtSyHq6sqeUBsixag9mX4cKmHkxXnDci5DlH3L
	 RpGNM56TbMfxtpSThIlKrNojYqvUJDQVtaBjolhYTxzqXjIqCk8kTsXAaw4AnnSddnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798851940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
	b=UClgkb/wqs31zcJtTrndE73BNPuINWDceg4ij6N3pQEjKZrjfs6bcfvKe4oz12PTKuJ5
	 LTYAOVfGBooky6u977+yK5x2/d7coHKYUarSqt4pgSTdlVERe9bkkfToh8uUm9Ub6zoiX
	 sdgy9jCrfreVzSCGP/0a/MGGfWM36XsGHfDn8U9RWiDHCMXK75hTco3G8A1in6be9TmBb
	 Nz5gqNNq+SZxZCyFYwztiaysfx3XIE+pcW8f2ysRCSSvyLWzp7I0zfOUilLFVEMyUHlQr
	 DZ20ReX2jkrDkYa+TfDiGWMFF0z4P5uEweQBBzxpMdKnbtKHwRkTmSDzKy+agRw1HUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVYtwewM;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D619F606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 01:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D619F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVYtwewM
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b978so5266510c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 17:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798851939; x=1799456739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
        b=hVYtwewM1LX9AGh5XXr7ZH60qiY0ahvKbntGtnQiv9IJYMzTwkTFWExNyWb2QQcfRb
         CBba07qxEVmn/nWlacgWPHlJ2hXyEaszzEfH/3cjksWChIW5G4SWUiMBnktSXxSm0X/3
         hZqxuxsuwJkgIhduwN6i05x/YyYfI+n4Na4010vDnYKjLsPNjRpHaTgGZJHMB4zFHRyi
         hZNEAiwfDRFZ5xTpvuHEtUhQ14jYJ0JyXANMO3A+w8liG5RHlwXLqihGryc5vSn8NyhU
         3dBrFu8sydKN5wzd5Tuak8t0KtitxF7D0tGGvpZlXHQ2GODovwdbDsxX1RUGgKjvnFW9
         ojPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798851939; x=1799456739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EilvCFTbSztlJD3wieRXPsKfesbzWbGzae+3nE1xEY=;
        b=r7RKsI/7D90PgpmkKz+pDxDhD0STRJtnz2B64eIBuZ64K9VOIPFjc2NoT5r/6moSMH
         DxTiuZxZJ13r9fKGaUFBFd8KZ0yQ7tdCezVll8Mc2OFI9xjHZbt4U3NS724iJORfaxT2
         JReUzizB449x7YfMuZNdQv1yEeGj0KZs99gbvjUfTaMxR7BXO3AFbt5Np5qITvysu/Ch
         ySbckBVydsBnXLKPdPTUsf0pWQAQtZfcGwIJPyGoajLRiNMRUIaJTojqildZLbf85tPP
         gaccbdKwIS44AT4wyb35fViv/oZGRGBs4QiCsG50cOJcbdoqRvwq2dt1FX0KTLRdTlzd
         Yplg==
X-Forwarded-Encrypted: i=1; AL+hErFFKezvX2OnJNMyQtHcYkS65kvJQ02hqW0NtVPm7HLLsAYqskIsuFDhhoApDyG00FDSB4LSwbOmLAlI2lA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGcKfiHyYdtMF37KJlVzWl+Xxh1bBR9UWDlViJxameiT0NmCDY
	1PAAr226hP2jzlFNQf8pRsTP8XCvqp+tPFPRW5oowa0J/HZLaNcyI5A/
X-Gm-Gg: AZFdTZfkxlxk0YsBXmUD3aL/y6MuwTmbMrsmp8kh8yuWm0qupXXDcq3nOtKp/MbW13d
	o9Zs8eaMGYNdtLdYScGg882jXq9QAIZBCFG4mEYkJhFh3zWXy99iBmYYi8y69qZA4XdMab94yT7
	D2KMtnK12tFwiSEUzaQpLtieRf/LadhjUV9AHpGURp8NDH/A6GB0WznUiZPoHuRwf+fZ5YYkya5
	Lr2qDZDqrzJ9j7MFxTNyh6zBE0ZuwQO2hknshS5HCr7MlELq6oY7m2IApBWCsh3PQcJCgWFFwDR
	Wap0UmXYsKno3hGt/HJMEYiejjA78OCAB55rcFV9s1HMipn5bRc/K6wNsQBESc6HGgCphVw6H/4
	7NwRCDp+Y9gELYAs1k94xlar+3HCY0eMLY7wwyjn4+6vmQPPsKC/mn25ouVOktaZmJJWBETgpbs
	qeBiMovo8s5F/j9BEwa2sfdA/4aeRGohODFmSbcb4JOZcOeL4uU3zOrWlnFH89/I+1eicO+v0p6
	8TV8XYjbUkm87OkA3i5QW5K26jF1RDmm9WYF8imT6LIxvHhQt9HGjKsFW1fFwJyKaWugFRdPAHM
	BAKrL7KGvxgaFbcYvZHIvB9f5kzeafP9yqZz5q2G0u5QLtabzwSELHpDe/YexAzFCTZaUTPUIDv
	LbRIzlqEQSrNOfcs/WN0wdGDoFptcQDbiaFqecgInQHdfytKmyw46CdZCLOQZIo7mKFKAEnoDY8
	cBvsUkL+udiwDu3cor2geIwlbEnm0ozunj+NkJSIlcS2EIQoHvKRn+Vj2+xCIlu2PSKJing3HQj
	0sn2RaHM/JUDAwsEZCRQ5RniEBxxtLgGZGLxau447dBGAcIODpYZPJRp66SoXHS0MoFUbtZcZO8
	OqbnFR6z1nzYiXiKpguS177I+Q==
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr35213208c88.6.1798851938775;
        Fri, 01 Jan 2027 17:05:38 -0800 (PST)
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm118108199c88.13.2027.01.01.17.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:05:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: shuah@kernel.org,
	skhan@linuxfoundation.org,
	brauner@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/coredump: add settings file with a longer timeout
Date: Fri,  1 Jan 2027 17:05:36 -0800
Message-ID: <20270102010536.3919683-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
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

The coredump selftests have no settings file, so the kselftest runner
stops each of them after its default of 45 seconds. That is plenty on an
idle machine, but coredump_socket_test and coredump_socket_protocol_test
stream the core of a process with 128 threads several times, and are
stopped while they still make progress when CPU time is scarce:

  not ok 1 selftests: coredump: coredump_socket_protocol_test # TIMEOUT 45 seconds

Run times in a 4 CPU x86_64 KVM guest, with busy loops on the host
competing for the same CPUs:

  busy loops per CPU    socket_test    socket_protocol_test
                   0             3s                      8s
                   2             9s                     31s
                   8            28s                    102s
                  16            49s                    181s

All test cases pass when they are given enough time. Raise the timeout
to 300 seconds.

Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 tools/testing/selftests/coredump/settings | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tools/testing/selftests/coredump/settings

diff --git a/tools/testing/selftests/coredump/settings b/tools/testing/selftests/coredump/settings
new file mode 100644
index 0000000..694d707
--- /dev/null
+++ b/tools/testing/selftests/coredump/settings
@@ -0,0 +1 @@
+timeout=300
