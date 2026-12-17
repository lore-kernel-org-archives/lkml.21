Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473991;
	b=5kmxCdezghnu0+TLlHKPAAjFyWuCpzlRNN1ySPD+r7ce3pZNMQCDOayxrR5Sqrno4D1b
	 +oqvx6/VjvkZRXmbYF9obMsppijLl5FAW15Owuwr7RsW1oTOXBVgUSoMHIS0SKSR2NO2K
	 loUsmGEVftTtCx/4oF/f9RZsEXRA0+tB0dd3SWljiytQuklrJihsfy1i7WgGxxNA/abOb
	 sU0tzP6YsP2yApcY0sDMW41QtLc8I/yufGna5RUtzsaBumtjnq8jEnTMd8pkdTlMFndns
	 zHGuCdQoCzT914xnIOnoSp7NVW/ICt7fdktMSB2B2B+IyVLHheEjcdmCxII+aR3ENPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=lh1KeQaAABa0f0iM+lGEcyG1JKij+cccaL5Gjm/Hf2k=;
	b=DvMxNbsp1wdqIsiBMRh+RrL0bfY10MYTTMo+Wwc5tEqXYcrgkI9w2DCeUbZhx8IoKLL3
	 7Pbmo1EJU193+T5sDFgUDvzUnPg4QoK80rDVTdY/FeJSawTdRDTCKmOII6mKbmgsJgW6A
	 0GgmEv/hEICWpWkkHtDLwMXsommmjfnbyK7CLBtM2DAlWsIpCI60q9gTh8a4lKhN/xcxG
	 AaH9/IIsISsuYZpZe+CZRpAxtiL/NYfIeMZEJuHHmIoGBM1PThvpenWgdBh6MFqDjPh2j
	 Fc+VUFnpZiD067lR2dN3zBrtJQafPsOp/sr1umxBwgBoZoLk5MgOH69n7KoROhj/XIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqGC9Nvj;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425B7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqGC9Nvj
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f052ae3c86so1461575ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473991; x=1798078791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lh1KeQaAABa0f0iM+lGEcyG1JKij+cccaL5Gjm/Hf2k=;
        b=nqGC9Nvj4IZ7qvyMK7UzXZY8R/RS1sR/bGF/xK0KuXNwBj39LIn/kcW1W40lNbfWTb
         vD1ahVqNfk1YM2fSUtJ0ZBlF9NFu37YCFBkpfBrJB44Wv3rEfzDg4DLBqhz3cKntFOvw
         EWwvzlsAiJGzZy5EJoSmh2kT5mlcdhfQcVlZKvjCaSuuA/s9VATUnk/eNj0YM0T2Ag0+
         fwcC6yRtI/bPHlZ/VgOdRURU7kFa/mQlN9uW9GxY/o2qCT1OUy6WhlxW0CpRSdcTkpe7
         GYph80lqehMWsBp7d0rWNyyupKgB467wzuuCG900Q0tvZ6LUlNbYEd5D2jPbOHGDAXVS
         Mbaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473991; x=1798078791;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh1KeQaAABa0f0iM+lGEcyG1JKij+cccaL5Gjm/Hf2k=;
        b=XrU59WE9q/7aEH3ovelTvEIIROx+7Ych1IetEDPm0Dg7c+b443Sb8RXdF2KAhfldIX
         74CLBgHcoPsftDpy7FzmUPCo5MXn2/4/ffPruc6cXj5oi90y0FuOkNEytSuZY/ok18ik
         lbXA/BPmNN6gzgICINSKKARDTI3fNDfiDYEZcYegXL2r/2/aUbftP7L7Leaxv4TAi40a
         jSHJwWfzcIbWHcjbobTmM+P+RX3n0vzlMJuyMPOh66m0VwUFl7PniHkBFpktxU2UVfJY
         z+eMwkcbfTW4I4j17gxD7wAq20xbp4Ntz8VeXAEmjbmNWtIGOfE9MR+L68CIDcSsJxpM
         Seiw==
X-Forwarded-Encrypted: i=1; AL+hErG9bTXEDaw2xFOKF2304jqPUg4Z25yq35gk+rQyc7nkxXItEyOKXnGdEXU00cMnrR7KT+YN4+uwmYkT1xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdftUFOuZOrRHnTHtrw/2sNrCAEooSUWpnAfwYkr3VpfDIb8A1
	B+N9P78NJINnmoFXnVLv1njIgSuRiqKAIacm6KGyva9fwerWneoL0Kh1
X-Gm-Gg: AZFdTZdMEB6AOUiXLseYs7IFyJI0uus+Fhq4NpjoS1Eu4Qk0STbj0QomzSSaSnLgmqJ
	Rj4Xpb/D9xMvFLupQhVJZrnwNN7VQSypPS5zYDnZgkyeRyRSBdoBnCJUX4p5yQEkNYFCUIG3SOm
	BMgoxIGvFZ/zZM1i5hQt5fFvhorp8DuN7LdlaHdNgq+eoY3AHjXD/3NRXAU9d7mIaNsFcJMgUya
	DPSWiSaE3AfEjTU/r8XCtRIzWURHfQAcrf6ThIoNVnitpiHgtdvfjMmZEs9lWDpdUm+HCtgdmn9
	DXva0JCOtX76YnjIlmoniTcrZYCg8YCsJ5nVxCf/Y29VAAyFSv3XaOBvDMh1QTRNGE74TjJ0XP/
	6wVGCWBZmybGs0ZgPWMZX273XWWDlM4MebYmsoefuCZZ4mR0p8ELRF2LOg95bwKf9Y2H9kTB61z
	3FFHui5rXyAHDl6xUDj5Mwv3uRgOYcv6A0DBAtMORxl2qgd++/9ZJYRrDXhzFEBJJo36kGl7obp
	TrWqeYFWvpfhrOY/8RAnZNThDqgLiQHWyB6Jlu8Jf6u29TmKIhfMqzCDpHIHKA0jsIP+tBXbxPG
	A0E/NejhjU+m5iHat59oIyoKzuRhHqfob1ItMAozsgwRJdV3aRGGv4cWJygmkOAuTilO/hdUoTM
	4zlOl/qpD1/vOHhh93FS+WPuOWOycV7nG3boVq0WQvVuAwIE=
X-Received: by 2002:a17:902:ea0e:b0:2f4:7b18:baf1 with SMTP id d9443c01a7336-2f548feefa0mr3914085ad.58.1797473990422;
        Wed, 16 Dec 2026 18:19:50 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:19:48 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>
Cc: Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] rust_binder: report death notification allocation failure via BR_ERROR
Date: Thu, 17 Dec 2026 10:19:23 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-1-c3e885630874@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
References: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the ioctl
return value, and prevents the read phase from delivering the queued
error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

-- 
2.43.0

