Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013815;
	b=mGoxSXYGU729QgGtdY3duqRkcApnhk8mY9i91sdHYOeI+t2OXbOo1XtfaCYbYalfb8kq
	 evvPNs6M3z2mli8WfL3MRisf9EvsE1uVcFBwFbcs7HY/fFJBKMQXZqKhtaVYz8HGhv6B4
	 Cy+eXo95rPU/9YElP4Idk5lWLuX3IV9jTcOWIrdnoSnPzJfI+HtYlP4jbZC1SapnK5qsD
	 7NH8qDyODPVcIVY9MC3JBJsOCpAcBRZ5F2krFAu3YY7jHDTBdjHENkeYZSz2xAIHKDg2J
	 o2Q+kB/BBE9PshlOLn0Int1WQlf/NG5GIT4P/8/kbHs+bxnNsy9LkrLqMjj6Rooy9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
	b=3R2Sa0CytwW8M8Cem73/9vHUyZwFT00gFmYkPzWezWQxfANnDm78wu8dfjWAcP0mbkq8
	 Yk+dKpZMUsIwDNblBaKyUt9qmo3wq8qFo7H4oLaZS/KrfuVB0rcd3vlzD7XvwYxXdegQK
	 RvVo13hqRqou0oT7YI0tR+ojliPfahjUiFOhtBTEEJ6q3Fuij1C0khRQ8/sbhfNjWSLFS
	 JYK+nlVHnrzYlam4H052Nqw/L9LJncAfeqVa7GfGCzV81oethG4f1v9Wt92K+affuPMNE
	 A1G2M/jnjY9+Kkoa6at3Vq0Au48alWqm5SWR9Iwv96/9ZfaqLx1TXhUn83Ol5Kbui6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C79606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C79606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3SGJIbt
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1293759f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013813; x=1798618613; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=G3SGJIbtkrMIDG2wXbBm3hiL9CCqyJf9w+4TcOj6TXR+2JvvqnLkj54xig3XSnpe5Z
         ZZ6zDJjxNpNu+oULDNxHQOwCKbb36iSjaRfnxLiErIrnLevk1wanQUY1jjfYkQRceetf
         sW82SNkF8pK92AD9LAc9mUM+ZXCTLMj8LeAylRTYTl4qo8NZ1EtGjuYm6bz4HY68kORr
         whgTWB527VSwUArr0VxXaPxQ1KNKatO2GzBgzeU/rjDIjTpZMMGqsUkv7wPa8tIWc0I+
         gc2ZUIRdOY/bka2lMZyXu1BgzkB0aLy81VIZD4h/RfmuU6CY+uLG0Zxw8OS/oBGcMGbf
         QQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013813; x=1798618613;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZHdDgmjbtUDTdAemd/lSgeitwm7Czr0RCT2J1lzsvKs=;
        b=KxZ//NPzORarsWbXzXBe5746IQLbZA6HwShl9saZMpOwjk3eaMY/1LDas5H2xZN5fR
         Rh2L604s+2XbdjfwgGdGGJhanKoljywZC2X6p2osbj1XCQneXR7PVOF6qfyPV+wFzoVn
         ZSCOBxb8HoYyraoPhSE6BukBU2LiK5MVDSNbf+FHfThWq67DboU9jKTrsH08GgC92VUj
         ZI938xffE4K6seG7qNA4D5Ct4Yac9kV0b6ME/Myl/eSlqVzWN58vzw1Mi9AvlQwqtu4v
         yHswj0yFjVY2yGsNwM86isXBZ1dkMvvG3eh92sm27w7JzDSHRQKLzCg2er/dsMlLD5tx
         MIAA==
X-Forwarded-Encrypted: i=1; AL+hErH8mqR5miHzz+qSKLj3XgcXot5mnV05wveql84v+TZw/i5KLotaVZShQxq+w/X7LRmNzgh6K8z4TJx8eSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVx6MdGUrJN6cUGpBx/ABMDIYW7DPLuFZexxiQvNSAtCvsjOhG
	Y2yBsfWUhudWU9XjjxAD6Al/rFnzXl3aQFS9gfPyHO6jOsgF6H9n2nXl
X-Gm-Gg: AZFdTZdlZ9SMZSVTopUqSyDhRaBe1C3e594QycduPDz3780wJR6Z9ftKmBTpQZjJ0qa
	gM4KJaNpxQMnsvDvpGb90nVOY06gHuIDsqNy4IFseMySCngYOcokjYdnJMM2MQA9dgzYLBzkJwb
	y9ycksoieftrkR9U+Rptn0P+BjTTrkbVM9ukiBa9xqVBfNqGaVNz+fUdRHG9v5qlhEoKTWJfT1V
	B9fHpGBbykTnLJ17rRjUNUcjq0X3gOnGHIfA6YqGtuK19mVW5Jx7LgzikzxHeCkIlPQaO4Vhfsc
	9C54ircJnxcOY+tUSzu1dH+XkUvDY7TcFm98opKBY/ApdTDSxcSvaHhg3c4KnxF2PY7FDFD7AlD
	kg2Sr63DNgRinpAkZPT5iA5t6PmSev9Ti/SB6hbHJkYYx//9ctUOrZbXtHfB+VkCnAkPKgcLhHG
	DmSnJpzpHxhKYdSqnQQrDAJHrSsxecwG7c4hUudw/D+tr8doYG38c3dloJ6EmOk8rZt0FD1kYzn
	dkeiZhJnoLihZAeU/+dhQizPLHqBlkSN1qKxJm/9oZvhs++Y9Ns1JyqEM6qwrRrKa5WtKea8XcS
	wAy0KVB+sFJmwo4jdML/5AhtflY1dcfg9DxscDEZRG+MA8oLUZEPwgfe8DGlqGXVDg+mLNXxboM
	ZcTvV7d8RKaOJVUxFJij4yodFPIA+twlO7D3iu2FAQT/JbQtGbs10eP3/DXDOsehyW7w0uO5uov
	VgUlH68RjyCzKGGAK1xKERJGHi/qGl0WcCCU43pfHkFTeb56v6IIaNviD3Ifk50zWfCA==
X-Received: by 2002:a05:6000:3cf:b0:4f1:497b:82f7 with SMTP id ffacd0b85a97d-4f1497b87admr621279f8f.33.1798013813085;
        Wed, 23 Dec 2026 00:16:53 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:52 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add OPLUS OTG VBUS quirk support
Date: Wed, 23 Dec 2026 09:16:52 +0100
Message-ID: <179801381206.356402.17576132083309258900@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Rebased on linux-next next-20261221.

Changes in v4:
 - Resend the unmodified series via SMTP: the v3 patches arrived with
   their long lines hard-wrapped and did not apply. No code changes
   from v3.

Changes in v3:
 - Resend the whole series after v2 patch 1/2 arrived with its
   "diff --git" line wrapped and patch 2/2 never reached the list.
   No code changes from v2.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

This series was prepared with the help of an AI coding assistant; the
submitter reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
