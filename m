Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839630;
	b=1ZXJfMog5g46U1ndZO/FTTvH60wyfgNEWyQzlpYnUsNZKHW7nK3Rxj8PQDhVkD9oT4AM
	 3JWGzPgnR6+WJtJDiyuRckc0lWO3IsulPlhdMVQ+dPbmtx25juc6NjR5TJXkqidoDMjuR
	 KB1JZOa3PHA/AqEP5LBpBpvQf785DVBiiVz0+5keiAEJZUac412Lcn57mjhfQdoLec7Fl
	 x25cRnylPJU2nyIXxOAEyxdxp+RFwMYdDhlyjOwQfudPTm5KaDk3Jc1ogr8DXQICKiYXy
	 xiUwDN1UoHHwmvWUANDQTi/gL7nXgDobuWPNiWlvjO3Wkv6SjG0F2tD2EqhHQuEJxUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zWUkZz/PHl4eAHj1RmRy3vmNBzoz01gHR+OYRIChoTc=;
	b=0+5XYlH9z04gglXmm9FYbYgSybbA/Uas3yyz57bapekRkKVo7a3mbnki1xhFhe41qbyu
	 VR6Ce1BnOTbQQT1BvKRxgb2wZL8qeC97n5RR/YI6rSEp7N1QV3jbInLyYP9htWiTM8oS9
	 p9prsZ1gXB1v3HJw7qE19vF0Kf01Y+LAOwxIFN85/cMMH/QNEFuHQ3Wwib4nubT7QU6H5
	 9wpvow6W4vfWYv9MgdfK3NZipgA1Bai3qebBfvyzj0lSn242Gym+Q7gAZXwQQtZSJMYQ/
	 lPgpDCSxzfm5tvOHGwqh3KoiA7+LqEhonacpuFotLiqCm2zdT0UK8NmnYO3iDahnJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkVD2WBR;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2065606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2065606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkVD2WBR
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1465785a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839628; x=1797444428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWUkZz/PHl4eAHj1RmRy3vmNBzoz01gHR+OYRIChoTc=;
        b=TkVD2WBRCkUkZXNwuhBA/KkolDX+MwVFqgoUZBgfE29nR0OA4qmH3vWeqX5zM7HGUp
         Jwtwy/Oy9ZB7dfJNMt25rqd8365YjyEajuk+BSoZGv9NVoEFDTFSAzqWf6bTF9MJWfap
         N2zBJFhR0uNRE3MxZZv+9/YYsSQC/fWT9CAPHtMjuj2JZQxHFRrcfbzZTxfGudFGAZEP
         qf0cpJYl65wIp9XYW/Uz2hYOyqreaKaTn8TAl3hGJcAjDroUj9oFBIQ3VI8AWUqSxW8M
         xAs9DSvbAVadzznwduU8X9W4BwhTMi16dLTIuYWwUP38kNfTVt/GU+UfaCbI8GAFMnud
         NusA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839628; x=1797444428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWUkZz/PHl4eAHj1RmRy3vmNBzoz01gHR+OYRIChoTc=;
        b=mSu15b11HtY1YDhsWFXbPDkSPUcaoucqSLeIMZrhVbEalsFPdhHP0KWnvbN2M4YYJF
         IKMelHHBI6Sl4V2LfYoa3GZStoAPB9vVpY2VdyE9x37iXVJ+nwkVDpompWtmOsQpQWqk
         t0vjeYN+cWuaV2FhJCnFRuEr3jU5wOABgX3vRYzSa5yyoz5Afg0sVCmAsuLb9EVzdmbB
         KwfA5bTx2nTXduw1P0Q+FD7c6Cd87AGu9UbIdR3S/oeyaAVPRZRA9CXloE3eqQR9ifZM
         WkmUbM4G2xBAnz21dO8FvPMYZxc3vupzg7b5qi4mtV6j7PYG4NEGeVmfW7vWq69d04VV
         1N9A==
X-Gm-Message-State: AB4q+uEZxf2OitntGPctLtHJXO4Mw06Lg076dUbxzxM+I7+7IMAVqcz+
	YqHjDb0ynXc9hg4IQaH7OFfb4fVvSx/KtbH29uPEsYUxEgGk7bcCdLS8
X-Gm-Gg: AZFdTZfbskDTQr8uP94pBG15EfW4FwkOrUwoeXYQN0wcp1rWxJQPx19xhOZUzREzGGi
	RrBp/x74rWw/xizf3Ns7L/Zy5gmw5TtWUZYwA2/toRjwf2ewBSxtZbIsUIDoRLoQ8uK8ZRqKpWe
	R5Wk4c2sjAhTCmeuFV+qQX/8P5Dz6FCnzhYGz2cjV+RI8dfiRqQ1HMAkde9UmX63/ORV2Qs7f50
	El8OmrN1VHGJ/1N9AnAXdb+PVMlFrSrMHFc3C5riQ+47M5JQtCh4iEQTE0+ypT28bKoHtHB/YJE
	CCXEDG2Rei4ZtpQVwf4+mditvnnzWo6aj50XDZp7r8lIRPWehCUe7eppOQ6zPssjn24M0op/N+H
	Xv+G2FS8Wua6SSr+mFc+KayFj1Q6rZPXcODuHqqfqqbnvfKVmmIv0aK3/yYXyPXxgOAcn+vTkPZ
	NyQvPeQesfK8Muyn+x+lbq6+2jciRukLqjcK4KtJQmC2hU4LdlmzK6J197IGe3WQ20pP2ABNf3j
	kKPb98Pbs3HOhdFw5tprKtEQ3VjUZs6/GZPct6uoGE9BqP3+Lv/d1cd0V06qvKCCvn4J3gW8RHw
	WXLJGxNxp1cHwAxkGNfGwM3aRYomrgNhZ8aTUzor99KgeTxFMtUGX8VOfr3mOvXNZ8SMXl/Q5Yk
	FrAw7IebKQw==
X-Received: by 2002:a05:6402:2406:b0:6b8:9d20:1371 with SMTP id 4fb4d7f45d1cf-6be65dfbd38mr2156423a12.14.1796839628008;
        Wed, 09 Dec 2026 10:07:08 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:06 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 0/6] mfd: max8907: for Lee
Date: Wed,  9 Dec 2026 20:06:39 +0200
Message-ID: <20261209180645.22996-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

These are all MFD related patches collected from my MAX8907 related
patchsets.

---
Changes in v2:
- rebased on top of 15908e5a31434
  (tag: next-20261209, next/master, next/HEAD)
  "Add linux-next specific files for 20261209"
---

Svyatoslav Ryhel (6):
  mfd: max8907: Remove platform_data based probing
  mfd: max8907: Switch to resource-managed versions of helpers
  mfd: max8907: Convert to use device managed poweroff handler
  mfd: max8907: Add restart handler
  mfd: max8907: Add ADC client support
  mfd: max8907: Add ADC cell

 drivers/mfd/max8907.c                 | 243 +++++++++++++++-----------
 drivers/regulator/max8907-regulator.c |   8 +-
 include/linux/mfd/max8907.h           |  57 +++++-
 3 files changed, 193 insertions(+), 115 deletions(-)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.53.0

