Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455807;
	b=bTkB38xdZg5QA1sXf+iaYr4TlZ4GWA0vkgshmzfTMEycAjfTHJoSXzHFpLltvKJyVZum
	 eC7zVflgWiDrd/tX5Q+sqpOinPpndi1HrcSbpczY3dll+9nL5h30X6zqw2V+03RbzsxkT
	 5SU5G7EzTCSu+NObYzSeto8me6GoU44DCxwz7HJxWZHC5YoeuxBEnfmoQQQ+SHev8+pYn
	 Ce4su9OYnFq4wTOOIJ9QlgoUdLUP1pwanpp4KB07G7m1uvMZmXV037/NxqScKJ7XAy6ZE
	 QI3Tb/NjFAbyvvZl6YYINuMDTXBujVxMg3gAEqHRPBkOv5UPP6spW0TUmU0dd6ImO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
	b=XlWLsJgvwH2qvNQqdkCzKUPNKVFuXX5CXbwKHLTe5zBizNqCjN5NwFCapbFnlZrRA3uK
	 0dpsDhgtQVMAne5qb/d6B/jg+nBeu6JKKQtDfA8OuR4eGUIEn1Vn+YSBkEiLgKJRK0e7/
	 fy6RZGO2EyoYRiKG06wQ9EpmS2AyzR6GbTvVByB3ycKbk3vDpvWkcxs9ANj2W6WSU68ma
	 ixY1AmIQIIrSlC2xfH26EKSj1pwkGMWNslKF6YpdhArTiv5wNYj9eKObE4LFAi2zTuJ4Z
	 TtCIOgrO+RAVN2Axsh4Ptq/d6nYeG17kNlaM7Dg17VI6jlSnDCLbUhreNBuV2L4WDRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA29606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nli2cuZw
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso8522a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455805; x=1798060605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=nli2cuZwirouNx5dlPb7V9w4LjevTWD+DX4g/aFFRikQetxbwLTlKdTL/pMq4uObfC
         irDj/5m6a8Z+o382EjrDy3HtHO4LT8NCr9XP6/snpwPD/mhGkW1QSSoCTVDM/tfxLo98
         j8GR0mFN+XJ9c1av9oSbxjpi3LEjYuFyaX6UmBU1gzHK+wC1hqieeeFYZ6vjjrt8Vipo
         D7JAcgxm45JdWM74xH6fHP50/AeRNzlmuUyNYoVtvj7BccNbFmyKpevTlta1F/9J/Eg1
         9fmSjoI8069SBHRn2T4mKWjIxSgf0u4h1ID6Q0BLshlP+1FMuDG0YTjq3/DBL18oBQir
         WhLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455805; x=1798060605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKCFEp/E9d/7SuPHU3K7hJ9neld6UTeBMJhMXHfA2p4=;
        b=eqVNY+jOq5vsoy/Npa25iIrE9p7euq1pVp2GwYP5Mi0EroDLXqKw5ae3dE6mjc0U4l
         pRAnJsgD0RcDOWNun64D69eDbYfgS5Cc4muG0rjdKin3PcDXRgOIy6vbEwPNVUqydHrp
         OLRmqlBodkMtlHbnISb+7xcKgnTZ/d9EQzQdaLwmD7SWFZudlM2eZvn4O2UtHCzGT70F
         eP6ufUHfp8SxnbZSQvFN2U5NdkdocYnHWbQ9i0koqZ+BWCfr8uwEDLbBxThvGyYH4KIZ
         PRO1MQlqj/4d2q58nzxp/+I3moayXI2f1oWAwA95f1UmcRUl/PbeH233fBnQ+jdT1b+X
         El+w==
X-Forwarded-Encrypted: i=1; AL+hErFKD0aqlZr558Ew07BXC7hb2aBGEu6aoMc4bcklAzOp+VKL6V5J/+Tl5RhGh71CP2A/RZstNapaQlKHPms=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7pcgM2CKTT+atmQf4bDnUiD8Yxy9MXCY15hy5vbsbz68wPK7M
	wLJZPtVyM/Uy8iUqDwiVTqIa9nxsQWivm468kvvBpVS7Ysy0I3SZHlkI
X-Gm-Gg: AZFdTZfxQygLdiyHFMsN8WuL956mDfj1ZhZnAtrA5qoCYEmsRDTuVPYHAEq1EB9Ttcz
	J/Gpx3Irxc+bzl4w8x8DNvpM+bTkhfM6IxIjXp2NYtU1vI5xr0Snbna9ObgFUYT2N0wJn+qTBwx
	ehw3C+Yi6YfhcqwHxmQwzySS3x8Vj2x5iWL3QETeM9Uiua+iwWEfEInon4QwYCOrWZAeFw2vhnJ
	YIRiZhNH06+feqKCYm6hmA0efImOhVXyPd/ujNiz74hnQ3iGokrObP65KUwUIZ0qLTALA2gOFXP
	MdVNMkBTYeEQgkmEEYq0Nd24WCUTkM3vsMpCN7rinCG4RVeVXpJaVf/PangeEzw24cJIbXYKqlm
	PFD/KpPOkqO97faQCDuEkGhPlbQ7jGDrC8tjLhdOWgAteCU/4FCUNUEbm9fkNg4juvWkhe82O89
	y0BDL2SIiLBZUBrkB51M6eGjYDG7h5LKATn4HWWqdrPVbaEZGEcw2lWu1OLIm+zWt9spMaLTaeq
	HODzk1aY2ixAecaflHLH8tVCPc6cmvmzQF/GXPRHk1n08F9otwo3EJvcfdXgjRV1Hyv7O0zQINP
	iwK9KQ5wBIWJIyhV3N0QugMVj+2gEBDPsfLlUOXviCfLlhPF
X-Received: by 2002:a05:6402:1ed5:b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6c95e0c462dmr2609217a12.1.1797455804448;
        Wed, 16 Dec 2026 13:16:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650fc9sm2297661a12.11.2026.12.16.13.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:16:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	arend.vanspriel@broadcom.com,
	zajec5@gmail.com,
	johannes@sipsolutions.net,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	william.zhang@broadcom.com,
	anand.gore@broadcom.com,
	kursad.oney@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622 802.11ax MAC
Date: Wed, 16 Dec 2026 22:16:39 +0100
Message-ID: <20261216211639.224928-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jie,

On Tue, 15 Dec 2026 23:25:49 -0800, Jie Feng wrote:
> Doesn't make sense to have two people send it. You can add my
> signed-off-by for the patches I put on openwrt.

Thanks. Then I keep sending the bcma series (v2 is [1]). In v3 I add

  Co-developed-by: Ho Jie Feng <hjf3108@gmail.com>
  Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

to the patches that overlap with yours on OpenWrt:

  01 dt-bindings: bus: Convert brcm,bus-axi to DT schema
  02 dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
  04 bcma: Translate core addresses through the bus ranges
  05 bcma: scan: Fix core revisions of 128 and above
  06 bcma: scan: Skip cores with slave port at address 0

If you want to be the author of one of them instead, tell me.

Could you test v3 on your RT-AX55? A Tested-by from a second board
would help, I only have the RT-AX56U.

One open point is the compatible: you use brcm,bcm6755-wlan-bus-axi, I
use brcm,bcm47622-wlan-axi, like the bcm47622.dtsi. I keep bcm47622
unless the DT maintainers want it different. Is this fine for you?

[1] https://lore.kernel.org/all/20261215223908.177979-1-wafgo01@gmail.com/

Thanks,
Wadim
