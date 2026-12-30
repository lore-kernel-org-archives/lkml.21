Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645393;
	b=ZxuZriariV+az7Ge37rNtV/5QUihVGvVPeUlZwYQi552cIgPo39ZtGcq/L0gALIxA4kb
	 OtFSL90z2gMFNqYhr4Y4euApl113F4TdUfdG5vjhnfRAFTM6wiJJk29+tH9LKcT2fAGIl
	 7QrYycz/go+LRVNyQM7zbK9A+pMqIttyGxCsfxEMYINLb8thvWnQ+Mfi+36YpysL6CKp8
	 kFpKf5WTpj3PKQtAnI3P+MuqGI7y9PPrZ0fp2UdqxZEv2fC02qVFb+aPTuW0vK9AufR+q
	 A9O1HrhQUP8OhLmdG1J4ypbKiMmC0osBwzEJU5g8IAS0PkspTRwuw3hucGl1Ub4/abA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding;
	bh=w9C194BlKif0fhh8dyTxmzk4BjcL7s6FM4A13lz7Hxk=;
	b=KPBgyxRa2mIlb15a4iNANty8ITOaJ5z8sLQwvy1PjNzdatxxkcv/jXMSnYhdyohkfcU8
	 NQy1JFnT2j/BZN6HgLWDSVBh7Qb4DpzD+YJY3uzrv7ibGUdfnj8GV9rKuobqBAtuPJQPK
	 qyW+J8mRgF87+ABOpEbfsGQctdqqDH/GikOJ0q6I2Tes7ZPcFOgjlg9eBRQmqSDixENgB
	 IkZTzMg/AuLnFobBMIuOFK+bHQaP5KcGshsPjZR5EnGrlWyNu0z8cAHvkSSHrClEj29Ce
	 W2S7BM/VYzP/jXg8s6Rbi3wLl9Sgn/UZ9HfVcXkNK4rzBxTVAOujrGuVO8lDw5yl26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j99rLNum;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135F9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j99rLNum
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so1269321a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645392; x=1799250192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9C194BlKif0fhh8dyTxmzk4BjcL7s6FM4A13lz7Hxk=;
        b=j99rLNumeLN09hXYrj37WJxGSRd5LnvvWhHMqgGQRofjM/7sl5DTynsmm75MXvRgz1
         e4NciPFqL0/louVRWmUd8bDOeNhQbmzS17K5/Yl3zsWADYXWdJHXXy86oTI0y2Yjgojm
         sPkkyFeyf8iAV02whhLK9+KI1MyAIDK+HCFIEFd1SgSUgRFVOwPRNpiqJZ9D8TeZduok
         Z+/ZvM194KcJGwtZQCQlncrZVMiv7pvBVmnblca9Fz7+nDGAUDD7dInk5lXmr0JMriXI
         HEsVPOs5csqOobUzwoGbiox3cabzt8sZ1zjWz7CayQ63cQVTq88eLhdjO+evi4uN2jF2
         mhSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645392; x=1799250192;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9C194BlKif0fhh8dyTxmzk4BjcL7s6FM4A13lz7Hxk=;
        b=L0Wq8o3rTFKQOu7mCYNFzKTb2ohhVfBojJf4fxBXLIGomLYkqvQv7ljukOOKRRNYdr
         GMGyyvdut1/9Jq8wbQGyxbRK7CCou33TskfZ9fm2sr6J2tS3LtbiwRzHAE+mGeFAWSIz
         p96HUtVlffKO8shysO+icP5ErX/2tPXCf0xr7q9kK0WjYq0i0b0PjVjD7dqF/ceZmyrB
         5so4C4oXJe76kykFBMch2P83vua/XGKh8ujy3XJKPL2eZr3DnjpC3EW1si476TNhFPGq
         ESQasSxhB/PW7JTK3r17jickgiT2wCVk79SP/Mg4PihQc7F10bdYSKrQacnhzHl9HOdI
         lyiQ==
X-Forwarded-Encrypted: i=1; AL+hErH25U0lEJixPW1FfqKl7Hen7HZZZa/+CrYEkNW50771A9PUPtmHvi/LZcbBsnG6JiINpTZrsmCj2ysf0Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLoRzalbn31EgfWP2b7ciE9qGBLu/gHPpPsCdNAEUHu5wv3Ruq
	COpA5bL1CqTGLw738NCH3pz6Z5HMGrO41nct5ZFEHcnqtNijqp2ezKjwCZQ5cQ==
X-Gm-Gg: AZFdTZeSYzWqAfhZ1Etu2yiTplZLCbOqyw+FKmCtZO+GJ93bqdyhginh3gtmade9AZB
	0TwT88IBrdS+PmGPPw+oSPboUBgdJFisMOY4K0FRMlpsJmVxk1g/YFvaUnOmVxvb4aRoemiS+aV
	JOic/iJYU1VZUfgKdtOtGGJt2B3O0TuLDe6L9/WDxQq9ZErALfoBMW0EBwQ/Z9EOYvhO6PhyFrn
	8LF2gRUCDdrFj6+HL4++/6GFCqbH+lEVjKZbnkWPKR4fNRkLcJfElGiWNT1hqoDIyI176qGMITH
	f1pkS6xJfMRDL/CIctY6kGz4+PRaEZtEPCYdYVCQVL1gjxLJ/Vh6fsxZDXJabhV3pkq1utS5cBX
	AkJEjScUcz5rfmWWL6HKLLcnoy7eZ+s3PXORnODq3htBrK9/nAKZN8i/hSw5unjb0jRZDws7SC1
	gSV0OczNyB3dIql9+LNkVjmoidAW5j0r5A2ps/EgbafPBa0FuBsyZgskCBIC/xWaNe43BQYQHmN
	pTJtVGhSbrvETcmUzh4Uc+1wx3DZI628mSSXkTX0oZsvdDQ/cHtsUS97AyR7L3XfVOXhu1Mh+zI
	lXkU1ThbAf8TGkLU3iMuzAO3yNDIqee2Sc+fMcPy8PKGBtj7Hm4oM5hyRjmFn6d/4yGIEEEkrK5
	uBRJlCFmA05LZXgQOtuAZ20OGIcxZMR26Tgxx0A==
X-Received: by 2002:a17:90b:4a90:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3bbbb8db03amr16194875a91.41.1798645392322;
        Wed, 30 Dec 2026 07:43:12 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm35366255a91.9.2026.12.30.07.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:43:11 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH 0/2] platform/x86: lenovo-wmi-gamezone: Fix the saved thermal mode
Date: Wed, 30 Dec 2026 21:12:55 +0530
Message-ID: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261230-lwmi-gz-selected-mode-23a24bcf85de
Content-Transfer-Encoding: 8bit

When I select custom on my LOQ 15IRX10 and unplug the charger, I can't
write the power limits anymore, I just get -EBUSY. tuned-ppd and
power-profiles-daemon usually hide this, so I had tuned off for the test.
Patch 1 fixes the -EBUSY. It's a small fix for a real bug and can go in
alone, so I tagged it for stable.

Patch 2 fixes a race I found on the way. I could only hit it in QEMU with
a fake firmware and an added delay, never on real hardware, so no stable
tag there. It needs my lock fix [1], so I added that as a dependency with
b4. Patch 1 doesn't need it.

I tested both on the LOQ (83JE, BIOS R3CN44WW) with v7.4 and lockdep. I
wrote "x" to a limit, so nothing reaches the firmware: I got -EBUSY before
and -EINVAL now, so it gets past the mode check. I also pressed Fn+Q a lot
and reloaded the module 138 times, no lockdep warnings :)

I don't have any other Lenovo laptop, so for those I only read the ACPI
dumps, the links are in the patches.

[1] https://lore.kernel.org/all/20261228105659.17254-1-punnaysharma805@gmail.com/

---
Punnay Sharma (2):
      platform/x86: lenovo-wmi-gamezone: Keep the selected mode on events
      platform/x86: lenovo-wmi-gamezone: Serialize thermal mode updates

 drivers/platform/x86/lenovo/wmi-gamezone.c | 36 +++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 10 deletions(-)
---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20261230-lwmi-gz-selected-mode-23a24bcf85de
prerequisite-message-id: <20261228105659.17254-1-punnaysharma805@gmail.com>
prerequisite-patch-id: 2a531b0c0be08368fe2b1655eba511d6b13db498

Best regards,
-- 
Punnay Sharma <punnaysharma805@gmail.com>
