Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837668;
	b=QuBkdfFgEWed81U0EdS4YqnLnhujEhMxxUUXrj3SgyUbX2CDsoOuM3dCBkjv1omCOiG0
	 cZFQGh+aGArAK3vTHEFq6X3sA9RbVPVPE8evuXWVQE76CeE0AZDI061wWd96lejMvTr0c
	 83LOAm/4+BJpvLZK+NnBAKCyaXoo3BfUazODHLdbrAWkhsICUMtgKzL5J+l12iRor2pue
	 1L5MnSF6/iYF0Hd0ahAV8YFQwbfSF+zL5ji4veShXsXXP3aqtBL+JyUYkjTRxq4gnj/Bs
	 C4sylkbj2yOO94W4uig8fe4sj2uHj1revH/hky7wIp3XD/WA2OfWHtIUy6dpsSC/4DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
	b=RvnAePNmQUEuRrjngS+9Lj+pyUE32bRT0iuQ/oadquAw/eHHa0tzVMJSQHER59u576ib
	 Z86MKaWqNL9ovvtowkT619YeHxZ0SYkT8bNgN8YivB/oMLgk7I6PHeyc+vZ+i1173zeok
	 2F55XoTXBCH0/2cjmgVnE80HgG1fUBEaTvuyvt4kdl1LVh6zqWnnX3YVbUWi9jJoz4DtK
	 BrNZ88SocMHiSCmW+vFRR6+9ticxf/XTU9ZB/uvgIV0hLVfSeeS/K85uvaAe9BB8h0KHR
	 iiHGIQJarK0jaz7hINN42NoiBuZJHUnnRtjer4iDOLQOtNZkhwjAoU4t4AnT8b8mh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+hsKSGm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNvZbXLZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF04B606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF04B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+hsKSGm;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNvZbXLZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6hSSB2269147
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:21:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=; b=D+hsKSGmuPU/ThJJ
	CL4xGtCFekgbEeRuti4xWAAwN1uRYI6HqLesnvSq7PAnKhfsSnecT/oiUj/6W0Bw
	qAwQeYNq2k5WrlYxvx1XQKDHMp6gfzfR5d5F71cV2Zh6zKrE88LOlZDwGwwGze7B
	ijlQpre/XfgtRlydARt8AnZGQ/e9HbPTwoKucurDU4kEZcZk2vSeZSIEiWCIFnlV
	q3/e7PHpg5e0BiJWwP8IrHDtN/cy7EXCAzuSlewgBUrFRdqNxhb7OmvkZF/bh2Ye
	CJarNVkxE7ZxDb9v/Xq6TPt8FdUuDYotiKKtdh2tu2fNxDHhOoF3iyIBVGVg4O66
	fGOGWA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr3yk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:21:06 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8eab13d75efso2129618b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797837666; x=1798442466; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
        b=dNvZbXLZSAZ9KWx14tSXvlf70bA4Fg4lKDNA13NDDHlmdEcvNDq/n71bxiOYuRhHpt
         g9VC9Im4ye9no4WDr25l5h8F6pLFF3k0kT3bfsrk/hD/bwCBZw8JhPpj54JM+kbQgkyp
         UN5bfynwWtXUXH95xQXOdMqVfaVM+mIzPoWgZCsTDjl9jiFkTPNjP44TP7xSg87SjKVo
         9PDs30k08w4+afvVWvEDg5JlXOqEuB1voVRMghaunLBH2gh6VDCqXqY0uM1LbRXF8duV
         pikeDbre7ETn/dV7wX1rVrl/jcQRk667FQkVfbHyQZK0eN/k6KwmGMPVD2KQSQFgdqnq
         LPcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837666; x=1798442466;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W7IG3UFxhI1zzqF+bVIn4ClwUAe0CN5dYnkmretaG1c=;
        b=c8gLo1Dql24pXzGHt+lljI9U+lARCZ9QFWEMxMgPwZsu9+7MlSfWpl0xcdrTFKPRdI
         9eN1S960iFnypX37fPm3PRIvFSeYhpJM4KR9eli28F9Ipm6tECWZ+Lu4z0aYYa0jOEs/
         tpDFZvUrUsME3v7UD/eQg8/cXy21+X23v+JmBlcOhbWJ2SIBqgLWA767rusc+OBnvrFf
         EicmptKFG5esc9xY6yWtqB57CBXzZQW6YfMY1M+5Ms/HsmGYBB6dic3vL4ZYONZzdhml
         u3UbcMJSSL5kH3naDSlHwrUlnRdlBWp4yRrxESOMiCC5NTr54vWebTY67s3XH7VcK4wt
         olKw==
X-Forwarded-Encrypted: i=1; AL+hErF82s1xvxpf0jl9kVhD/CSFIUMEyna+Nb07G/mRZRMiWc8EEo93npSRPWmct1gEViYZiMZeVQ9QqNZ1/2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjz01cCxITLiubYaj5SPuj+DpIL67hqNTq2lYHnhpC/9V8kOdo
	vUThS1ovj5TdMo3VSZUiM3HLRwDckU2O37o7/d5NEhpoIqKFva0lS+ltQER7+qL8TsJWJoYGlU8
	g9DlAJBZdJEXhnisjcOHfEQ1jrMbe+VNdoiDQ4Gw2WwslipM4z7b7IkO4dNpMtCWaQ34=
X-Gm-Gg: AZFdTZdeGYsDcYY+cqM2bkV3wejvh7hkAXUAVSk7kovWvUdJEeLUq2GiSP3uR+N4IEC
	jzUMx2rGjcMg5zTv8JmeGMmzaDhCbRZAPiAk+e7bftAntOZyGmAtbn3iV6FjnMBfPiE8o77Hl0P
	+ZeodgRCGQ8z+fguan8yB/mnBGNa84XVtL1m7JqYG1chtMjppX0cgbmS5qU3zIY/PSrS0fzHlSY
	U/2ke1dVqeVm3FI+BCbJWv1qT7PycSyBxt636oSoo/5I9Zhm2v0xqHsMq6VYTrzC+Ez5/5Mdpcv
	zMf1jzH2LpJNHhgvOgRnv6pqo1NINiQIuISn2jhIJrR+NSawRvdoffYSi4wUlxHiR9mPa4xL3C4
	aOyN/QBHSByeBR2NTTROOQtCxilNx8NyU5dBx+ywixMHc5Ga4Ff3ZfRd0E7PJuUvEJnBruNJwKM
	6qSz8yhn1fBA==
X-Received: by 2002:a17:903:2311:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f58ccc004bmr46113155ad.40.1797837666105;
        Sun, 20 Dec 2026 23:21:06 -0800 (PST)
X-Received: by 2002:a17:903:2311:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f58ccc004bmr46112945ad.40.1797837665593;
        Sun, 20 Dec 2026 23:21:05 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm5504075ad.8.2026.12.20.23.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:21:05 -0800 (PST)
Date: Mon, 21 Dec 2026 12:50:56 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Sunyun Yang <syyang@lontium.com>
Subject: Re: [PATCH v18 2/2] drm/bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI
 to HDMI driver
Message-ID: <ayjTWLRAvvr/Xyc7@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
 <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
 <DNO20P0VA1LP.14C4PVJCLAZU7@bootlin.com>
 <20261218181820.GB1102805@killaraus.ideasonboard.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218181820.GB1102805@killaraus.ideasonboard.com>
X-Proofpoint-GUID: AXVNewGqz1fzDi_cPZ7xnwIgmZOIV60V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX18fxko6lvkca
 XiEIsZz0hMznA9UqWGmBXi1ZbVzTblif0PD3A05eLLjF4H0dgJcXg72BTBDRxBWkN1H4njiNVTo
 0hCVs3V7S3K4hT44pDZ49+0YAXS/Z1k=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28d362 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Kz8-B0t5AAAA:8 a=EUspDBNiAAAA:8 a=oR8i_hDiTYMFqalzM8gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-ORIG-GUID: AXVNewGqz1fzDi_cPZ7xnwIgmZOIV60V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX1rNW7r251Ads
 gNnXnRPOjTaHIjbzI7DkSLdzD04XL7BuIsq8lTiBDwxEvNf830NmrCW8DrrsHMdjM3WbHeLzb1J
 P6EWzzCAF5DVINFMWIXtubqEblTvTXaGKPWf13vdYDldEQT3orczP8FDpIA+GCs04HWaEs7oFm9
 Sjh6nr8ARCSbGYEW+WamsF40+wxnI5RQGCNGQlfseaVJ/XiwwwKHN8QuvYGjQUVIM4svvDNiYAq
 mKPNkHMPHC+4j6m4EqA7w5KvWjNmTAKSyPaM1e2odoIeEoFNaJqehSkdTqWzwCy67j0xPMXCe+v
 mx5qxxD75lSwiK/g9BaKNuYoe0v7ToDKINemjtCvxe7i5y45bFQNku0Bgam6ut5iNKzGcOiH1c6
 Mgj4LO1HBRCRnKVhfg2/rLSm4IQCz4nhfrT9Fwk3LaQmk/L7W3714moKGQnkH06DvAH6fioCmRh
 /VjZJxXfb6rozhqhiPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210020

On Fri, Dec 18, 2026 at 08:18:20PM +0200, Laurent Pinchart wrote:
> On Fri, Dec 18, 2026 at 07:02:09PM +0100, Luca Ceresoli wrote:
> > On Fri Dec 18, 2026 at 8:03 AM CET, Mohit Dsor wrote:
> > > On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> > >> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > >> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > >> > > Hello,
> > >> > >
> > >> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > >> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > >> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > >> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > >> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > >> > > >
> > >> > > > The driver supports:
> > >> > > > - EDID read and mode filtering via custom MCU command protocol
> > >> > > > - HPD detection and interrupt handling
> > >> > > > - HDMI audio output via I2S
> > >> > > > - Firmware upgrade via sysfs
> > >> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > >> > > >
> > >> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > >> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > >
> > >> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > >> > > > new file mode 100644
> > >> > > > index 000000000000..8700933ba0f0
> > >> > > > --- /dev/null
> > >> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > >> > > > @@ -0,0 +1,10 @@
> > >> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > >> > > > +Date:		July 2026
> > >> > > > +KernelVersion:	7.3
> > >> > >
> > >> > > This should be 7.5 now.
> > >> > Will be fixed in v19
> > >> > >
> > >> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > >> > > > +Description:
> > >> > > > +		Read: Returns the current firmware version loaded on the
> > >> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > >> > > > +
> > >> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > >> > > > +		firmware file loaded via the firmware loader.
> > >> > >
> > >> > > Other then debugging, what is the use case for triggering a firmware
> > >> > > upgrade? It seems to creates lots of complications in the code and exposes
> > >> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > >> > > simpler driver which loads only at probe time would help reviewing.
> > >> > >
> > >> > > In case that was discussed previously: sorry, I didn't find the discussion
> > >> > > after a quick look at the (many!) previous iterations, can you point me to
> > >> > > the exact thread?
> > >> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > >> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> > >>
> > >> Sorry about the delay, but I'm still not sure about the use case.
> > >>
> > >> Can't the probe function just get the firmware from /lib/firmware as usual
> > >> and send it to the device, at probe time, before the device starts being
> > >> used?
> > >>
> > >> The distros do take care of upgrading the linux-firmware packages.
> > >>
> > >> What am I missing here?
> > > The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
> > > RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
> > > flash-write operation.
> > >
> > > At probe, the driver checks the version stored in the chip's flash:
> > > - If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
> > > - If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
> > >   significant probe latency and risk disrupting an already-functional chip.
> > >
> > > The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
> > > with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
> > > does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
> > > handling, with the upgrade being a disruptive flash-erase/write cycle.
> 
> Isn't this reinventing the wheel ? There's a firmware upload API,
> firmware_upload_register(), that creates sysfs attributes and exposes a
> standardized API to upload firmware in permanent storage. Is there a
> reason you can't use it ?
The firmware_upload_register() API is designed for cases where userspace provides raw firmware bytes through sysfs. This
  driver takes a different approach: firmware lives in the standard linux-firmware package and is loaded via
  request_firmware(), the same mechanism used for every other kernel-managed firmware. The sysfs attribute here is a simple
  trigger to re-run the same load-and-flash logic as probe time, without requiring any userspace tooling beyond having the
  linux-firmware package installed.
> 
> > I see, thanks for the clarification. I'm not sure I have read it in the
> > commit message, ,so maybe it's worth a mention.
> > 
> > I took note of your v20 to review it.
> 
> -- 
> Regards,
> 
> Laurent Pinchart
