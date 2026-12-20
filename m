Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771367;
	b=I1fF+99ZgTCyx+KIzmMvazuQ2D9xMMpD5nOKfoY/KprEfcmbnoix2CiJZKiVnkYYa46T
	 obursKsA37JZfY+qasYEGdV/2jwvjPxdj6bKzb44+tujp8vCgPACyGIpOSS/rLi7JVzK7
	 JBUt7xfK6v3arxxuAbW4t8HipA8CEl5IcunXq0luUfG/9XvvDHXAUloiPRp9Z1fREYZou
	 WvAj1sJ4W5PpPMbv24Lj638eVYYGguHnyYTxQYD1OI4S7yPvMAFG5fNJrzkyDmofJDlm9
	 q5FZsxFMnxq3ZY4qZ/AYtdPdba0YIJGsrCIHVWNMXRjUC+EQl9WsilchLsdJx2kRv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:Message-ID:To:CC:Subject:In-Reply-To:References:
	 X-Bat-Referred-Message:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
	b=kO4wzRPEK3wBWvcbxmNLlE1R5EY1t4wDQVFgmSljQ5yQ3/F6nWD7WZS213MFnVEC98TZ
	 3v/rRovT0VbO7KPbLSJs6wcSFjGpI1rAESTHNNKwOeQjUBSbzO17urfDO8wUe0uDHlEma
	 f5yW/uqAAbv6mfmcTobnQVw3dHl9Y4lu7Cq0pf1GQreRPeBVCIAtYmjRPDfgTTAJ00gzD
	 5Di7kwR6zKcvF22uGa6A7XxArMvSZmwfSVLV7bm+iCl2y88NSxp10JBi1n8Ble3wLxRhA
	 SXukun5YeVucd7ZzONokOo+x11jRenO+y1TIrV2YudmJiurnN3/raXyQUBVxql6uZvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXKKBITS;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D53606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D53606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXKKBITS
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so6536901fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771365; x=1798376165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
        b=LXKKBITSmgWW47ErTIsdg5Lmpfgormt03RIRCbEXHoN5xvIf666oK0V0Pa+58Csw9t
         mGkvjVTidS1l3Hu+A5d8/v7eL9NwQBDgO7A9Vsf0aX/SD87fpKjcTkqOQ/gW4iWqT3i7
         oLCcTKcYknuFpKOi0awuW1iXMJpZKgbttqu8r6Bosbv22AGNOnSgZmyLTGpL68Nr2qnl
         BtYXJ8/mq+Ge0lht5v5a3rhPWy8elE9RegdVByaQsHuwRfFnyM6RFH54pDP1e3jU0+Nz
         GswO9yxmJ9jvuIaZwTWh/YtSFWghXLXQJHSVehBNXpbyF2KWD3ShgP0fsEp8uWdmV7Dc
         2+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771365; x=1798376165;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:message-id:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhcONPR0YJwn18pyGCH0G+mURDqYk9PLP9xLKUD7OQ8=;
        b=aibEom7DAGm3LkWXCogpH8vWqEd4BWp7JR4esUqKBvjhWjviytAQLgqeElIAVRpq+w
         FcBoDRS8cIGYX7gAD1E4a1qse65jgPsS6G9iYRlvgbpP4+NP9Zr0evCsGQg2K9/oNirX
         Piqncb1kPwoTdVU4ntlrW6wo/+O6kvk6b/jHrUjnPeRzyibJtStsF0UmXrZ5V7rkVNFH
         G02R518mA6zMiDwxxC/oLaqAglbxnnuOQ04vgSyOaNRhqvybCFLwc+q1X522VYkq8dy7
         s9oz7d3Lw7kyj67Hyf47v5Kxgc3M1cREQX9tIyZOd08C15bEuS/x1IpZW84HFhWGR0Ni
         U1cA==
X-Forwarded-Encrypted: i=1; AL+hErHbvY2VTnSERJKr0xZbEbkm4VOmtzuvHfhwP8MuBA/jRxPeOkJrGwTXR31fYLcvqPv2YXumykL4g8vdiyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOLhVEakLO2K2+VkJsbFTqfrQARTzRhmcLZu7NUXZCfI8QUOcN
	AeolUA4+UsyLFoR5zQ1hdDHMAeCMVqHm9SXpuWrH5M9lbni2y/ibm74S
X-Gm-Gg: AZFdTZcKrwpzgAimPIHC+Wfrl5PwQo3mR7fFef0KaIYicZpd2aEWdNb61keoWI7JZRY
	aLFiQnNtwHip4dmPAYfXLstBNUySTa7NhMeJvcFC2K+BqF1eHiDkUPO5XmsewywBtMREYiiOeHu
	dZ8Cz3VfFLAuHSETs3YQmyzifDB/U6Q1iRUkSznjFUdSxyTHuFNihIVU9dc09KRlXxpUOTYPfK2
	1+jKFyMIamvkx7s4uLpTp1IYseR7Lw8wDsqsxTbFb/6vYwJW5XVLv3PeyUPwRAlgWFoGd+W77En
	LRzTJiHi9TP7KHfuQwpcRB8JUciel1dSvmjmj8WEwm/cVf9+xJq2LTykff44oFT6uXChUxRT7wu
	mUXatotMGnHd2MXTVvsj9gWD2pWp6hxzK4kD4fPKqt/YQmoaDYCM7aXjI6udqHY6c94h4T+KZb5
	q9WMO/OwegpzwK30hp7Sl1EoObpdmkvxhTGeKZjWVAvB3kne+rQnh8aDr5LBJhSRypPakBMrAzP
	mbqHxK/AIpvN3CL101VxNOnD2FU8Rm14Yx+hw1uRolNVrQTEtObLjqrZD0YLG0GlbRGMsLF7J3o
	h5Cwgg9fTMaCwxAC08Fbl93cgvkjjK8fxTLzVLcxLBxl7k5saQZoH/BYJwYYHuaGNyUIVORxVEP
	yPII=
X-Received: by 2002:a05:6512:a83:b0:5c5:7a60:92b2 with SMTP id 2adb3069b0e04-5c5808e493dmr760551e87.5.1797771364628;
        Sun, 20 Dec 2026 04:56:04 -0800 (PST)
Received: from ACME.lan ([178.184.250.4])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5cfcsm939239e87.45.2026.12.20.04.56.01
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 04:56:03 -0800 (PST)
Date: Sun, 20 Dec 2026 20:50:06 +0800
From: Nikolay Vostrikov <anergo@gmail.com>
Message-ID: <1095889107.20261220205006@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>, Ulf Hansson <ulfh@kernel.org>, 
 Finley Xiao <finley.xiao@rock-chips.com>
CC: Jonas Karlman <jonas@kwiboo.se>, Alexey Charkov <alchark@flipper.net>, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [RFC PATCH] pmdomain: rockchip: Keep the RK3528 VO bus active
In-Reply-To: <153806355.20261217043224@gmail.com>
References: <6b204afc.9fa2c45b.2241e9.e8ef@mx.google.com>  
  <rLlFCASIQq-NxJPUcGQkCg@sntech.de> <2810628439.20261215224919@gmail.com>
  <153806355.20261217043224@gmail.com>
X-Bat-Referred-Message: msgid:153806355.20261217043224@gmail.com?to=Heiko%20Stuebner%20<heiko@sntech.de>,%20Ulf%20Hansson%20<ulfh@kernel.org>,%20Finley%20Xiao%20<finley.xiao@rock-chips.com>&from=Nikolay%20Vostrikov%20<anergo@gmail.com>&folder=\\anergo@gmail.com\Sent&subject=Re:%20[RFC%20PATCH]%20pmdomain:%20rockchip:%20Keep%20the%20RK3528%20VO%20bus%20active&date=20261217043224&size=0&uid=17&baseindex=16&action=reply
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Hi all,

> It is still unclear whether the VO bus must be active for the CPU
> to read BUS_IDLE_ACK on RK3528.

I reproduced the abort before booting Linux on a NanoPi NEO3 Plus
(RK3528A, PCB 2601). After requesting VO idle, I could still read
GPIO4 and SYS_GRF just before the CPU faulted on BUS_IDLE_ACK.

U-Boot 2026.10 loaded a standalone program into RAM. It ran at EL2
with the MMU off (Rockchip BL31 v1.20).

I wrote 0x00800080 to BUS_IDLE_REQ (0xff601110),
issued DSB ST, waited 1 ms and performed four 32-bit reads. I saved
each result to RAM with DSB SY barriers and no intervening UART
output. Each target had its own cold boot and a control boot with
only the write omitted.

The first three reads succeeded on all 12 boots.

    1. GPIO4 VERSION_ID   0xffb20078    0x0101157c
    2. SYS_GRF SOC_CODE   0xff380180    0x42554c4c
    3. GPIO4 VERSION_ID   0xffb20078    0x0101157c

    Fourth read          Address       No request    VO request
    PMU BUS_IDLE_ACK     0xff601120    0x00000000    abort
    PMU PWR_GATE_ST      0xff601230    0x00000000    abort
    GPIO0 VERSION_ID     0xff610078    0x0101157c    abort
    GPIO1 VERSION_ID     0xffaf0078    0x0101157c    abort
    GPIO2 VERSION_ID     0xffb00078    0x0101157c    abort
    GPIO3 VERSION_ID     0xffb10078    0x0101157c    abort

Each target was readable before the write. In all six request runs,
ELR_EL2 pointed to the fourth LDR, ESR_EL2 was 0x96000010
(synchronous external abort) and FAR_EL2 matched the target.

Each of the six reads also faulted when it was the first MMIO
access after the request. This included reading BUS_IDLE_ACK
immediately after DSB ST. In separate boots, reads of CRU, PMU_GRF,
PMU_CRU, PCIe_CRU and VO_GRF registers faulted 1 ms after the
request. The SYS_GRF BIU status words at 0xff380030, 0xff380034
and 0xff380038 remained readable and unchanged.

Since the ACK read itself faults, I can't tell whether VO reached
idle. These results suggest that CPU access to the PMU depends on
the VO bus being active. It is still unclear how to issue a VO idle
request safely on RK3528A, or whether that is possible at all.

Thanks,
Nikolay

