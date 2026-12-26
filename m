Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297001;
	b=5LiFxT0P07H9FJlCjqM11JjEeECbmp1/aibG39cKIaEGB+iwDio+G5S9pHrr+SQ3pFuY
	 78LbfbnGtWyzgz0+/iXLSAKpojSatiji4NPVfvme2FHvGvSJy3hgSFW6bDAgx4RSjbXsP
	 3B2xzN106AqGXtL3TMbXW2dMhzkVKQRMdDxz9ERl/RbI4Wifnw4J+wdywmOvAWArKpT0Y
	 rkJMtsaeL28Znqsdk8sAb1o3ZcsArhIl0Ev/3MD12WdpguVuD6liXgCx4eSWn8pEx+2sR
	 hh5iKcoE4jcQo+Vqtfz5A6fWerMnQ0l2fDq589CjhZZNGUSOvp8U9eRRMR4ZcVfFxFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297001;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M4UfwpyarKx6zKhOOrgY5xK0Jzyp/g5ZgxzvSThnq0w=;
	b=zPa6fVXAZfLhB2T9fbxVmVN/S4KgP47gdPFTtpCgyU8HGjuvR3slhtpIiNybOkvznxFD
	 YHu0gY5E7aY11K1YFlcVz8y1ODCJkdcYxl2IPAVuv65OYzJ10AhNQaxX7rkqdWxgfxODf
	 uAh+LPW7O0kxD7uIIPStnKd48B0jRXFiT2/Zq3dJKCy4SegcqVeB8gDSY5GKW1a6NRmHL
	 eWzNqh25doLtUQk7XH5biXJzY0buL1clKQHl0k1PyXxj7jrqOQ8zksBzk8yLtTQcIOoTp
	 To8oyEMRsRDdNitRZiiHFqc+ur4rTzKNGr6ZH4WT2QTxflWHRpE6Io0IvWPRFT31MJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=jGRr9gmp;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65602606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 14:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65602606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=jGRr9gmp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798296996;
	bh=M4UfwpyarKx6zKhOOrgY5xK0Jzyp/g5ZgxzvSThnq0w=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jGRr9gmpuiYwNsKngYHxD1LrZSG9J5DDgbomDeBYRLrgL6M61+ceqJONQSZjDINfV
	 UbYljQGdnaZCIZ/bTfQCGUIBULOFxwStHd4GZgdpy+t7g+pAGelRGj+JrnKfVQXmY4
	 GiEVblz4kPC48i5NjvxZYUrfXhgg1tUzzthdqgrM=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id E223F0DB; Sat, 26 Dec 2026 22:56:34 +0800
X-QQ-mid: xmsmtpt1798296994ta34uif09
Message-ID: <tencent_EB85B560133A5DE6A55D7AB24AC4168F8C09@qq.com>
X-QQ-XMAILINFO: Ny8TND1S5Qyde3Uly+0Dr01vM6KYq8rDmR1/5wvN2iKmd9l/TTA2BzTAGfZ93U
	 hBfbxHWovsDLW5pG0scRXM1XtvSNM0oeFiESHE9+JUYg3n6A4GLRk2tRHGxD8YBQT9Z2adVIPBY9
	 vtHwty0+qx3N/VNPhD+hrBxJ7Psv55/pVjEs7KTo3Wh7ZLrAsnqoQJsm//wkPvT4QXpzjs5/8O8z
	 iOJYfOhfg1EZCmKCBnPydh4FtdP1N57SK10w1IN0bwWN0iDuDTlvulzYhdnpSPdHEWZ8CUrVTtya
	 JXo83hAq6ZIhy/fKsZndiz97CqX5hSPQhJfUWgbLQDK55LCs3FZcIxhafYv5IkeZH65TuA6vw0yW
	 +UHzrCjVxvU9P+dLSkw77zLYFdv5Xwu+3oDtXhEdsGiukkbzW7GASwzdfl+hLmPxrDPZ0i9hzClZ
	 vxvsDUlkCD33lNbpsGSmmKunKZ8GHMmH8cSrpDqnL83oMPZdJTY/hx3MnARx5RKbf6pj8jPPVsxZ
	 31fhWsEBfr1sX+KDDw5ogqqQYSQZrBtDE0CQGFmpzJPwkMGB4Hi59nQqaEn57drobf4Xk8W+jm4f
	 k7g7XN/ITWWcJyLnvNNgPZCYta+Zmo2idwUOLU5Tkh/BDhsPCsqkL6I2J9HhI57cz5T1IoAW4+mS
	 4u5gX0IlMo9pkNU3C+czMPmow2dH3pOin5MndlG2BlsJvCU8i1Uo2+RkGi7JbmTy7NGweop725Sl
	 0VOQvjnfkEP4APqX9xp39tVXcLEN53WUv8tx+6qyMDVXPtSPebIuvKzkAkiistdgMVxG9OYPdfns
	 /rvlwKMDgLUDPfoShR15eu/i80XwuA8EXtKL9F54XsYk2o6DpuyuPT2dDcjueIn2PT4tK6cQeU0J
	 H05k/Ap3Gml3BWkABNjfAP1voyQTjYQTJJOiNXeYaq37e4fSoc8cOvOs5TX0LPlD8KMmtXN5tffD
	 JKOMDfIso2R1Qb1xPZCNVAOADmyjcXtx+64I5PBi+/DHfknWMN3T9V+foyYaAs5PisgrsG3N7aEo
	 DYc9rbNvPhcjxuQ5ivEAl22CRfLRDP8ElxWaKyR86PmmJ0wsGRTvndebcUbfhZIkpKCoA8kt2weZ
	 BEypJCMVTFJVGW1HkDbJ/2UTRE+w==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
Sender: pnut@vip.qq.com
X-OQ-MSGID: <d56e95013991d3fa9fadd50e9c14fd05@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Vinod Koul <vkoul@kernel.org>, linux-phy@lists.infradead.org,
    linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/6] phy: rockchip: inno-usb2: ensure PHY is running
 when clock is requested
In-Reply-To: <20261110-phy-rockchip-inno-usb2-clock-fix-v5-0-d2e24582ab22@collabora.com>
References: <20261110-phy-rockchip-inno-usb2-clock-fix-v5-0-d2e24582ab22@collabora.com>
Date: Sat, 26 Dec 2026 22:56:14 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Sebastian,

I saw that v5 is already queued in linux-phy/next. Here is one more
board result from a Cool Pi CM5 GenBook (RK3588) running an
Armbian-based 7.3.10 kernel with all six patches.

With v5 the previously failing platform suspend test completed, both
on a fresh boot and with wakeup disabled on the USB keyboard device.
After RTC wake from s2idle both OHCI and both EHCI controllers
returned 0 from resume. The USB camera (uvcvideo), Bluetooth (btusb)
and keyboard (usbhid) were all bound again. I checked enumeration only.
I did not test video streaming or a Bluetooth connection.

Lid-open wake from s2idle also worked. With deep selected, the
processors and core pm_test runs both returned 0, although I saw a
Bluetooth opcode 0x0c5a timeout during the core test. I don't have
per-device USB confirmation for those tests or the lid wake.

Further full deep-sleep tests are on hold pending SMMUv3 system PM
support for PCIe on this platform.

Tool assistance: Antigravity CLI (Gemini Neon) coordinated the plan.
OpenAI Codex (GPT-6) checked the test logs and drafted this reply.
A separate Antigravity CLI (Gemini Neon) session completed independent
blind verification of this report against the original test logs.

