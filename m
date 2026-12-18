Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577450;
	b=DsbFU6jpJyw67nXu5VllOjvIqis+OD8MgSWEeRmvcFsL5mdM87it1V3/rJTpRM+5OsjB
	 abEgtDm6r2POuHtBF6uhpO5KF69jFzIutaH9P8XMnRwsX/1glwws0g0rorksCbQZ085Mo
	 QEe4hQgvLl5cx9Q1yVF5tAGQ6j4tGIkC76kM0l+4JUxbXuwxXYMfIiTnT7JNh3+Mo/yPS
	 /8UxgUEApl/nbgnBqeZp6tIUcCXIAQONfwEMlz0jMrJMGCu+YYGAVCGeg+J3rVML62E2D
	 VQXxYzLuUcFvm8rLpcnUQEqdJQKPtNo0ULkrPnar30EF+LMDvErNgx6xV3hS7ghGKSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
	b=DRwiP6ATX9TtC6Rd0p1ndn3W3E/pezR71ynfThhzD4tJXEvGlElbxVbPNDdg8sPG8KRI
	 dYp2+iWw7sCgBTOamzXrSKFXcZKyl5YVOVYkTv3RMi8eohFNf56BQTnmmNhbuih+0r9Xo
	 QOCfzgkK2dV9YRT1NrM892GlEPUsOO7ZDQheFUl0n+/eqSIsd7aboatqBKp6FlCyNYigE
	 sZ5h98Iby8SwDhZ6dMH80piLHhN9BXoRNryk/F3NxdDya2JS4xg3HI6v4QEsbzW7CvEfI
	 zR88aEefA/TluvtFdM26cZwtqJpNAn1DMDtpCGQEQwMkH+7mXYNGADuo5wFMbckuQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GQsJIxy/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eUwz8q/b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB319606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB319606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GQsJIxy/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUwz8q/b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3cH962106977
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:04:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=; b=GQsJIxy/xp7L6dO5
	qd14MG6FDsVhi/B67N1bOnb46FIoniOWUk2JFcVx2uEtpqKY7KN/e/5YUhsEnKb3
	jPBnJe8mlHo6h1bQufqZNBbKG7xPidB/QiZIOBuXWQfdrKclHYGt3CJa1Lga7xNj
	groKKVkEIJReXwEI1Ki3y8wqSA9zEUCW0wiqZBsorF5vDIQgxpD+YRutH1O510OC
	WmrouuP9GLMSZKIRdGZaa2jAAivXnOd34g7/KlMe8vIGayYftZMDQYkeTLN6fie/
	Tjq7tyg5bVORDn+3F5E7ucOCSgnmuSVVRCYBku2RVwrOC71oPYXzDlOgH3CwuWun
	40oL3Q==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882aqt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:04:08 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2002937eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577447; x=1798182247; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
        b=eUwz8q/b1Gtea9mI4+ZjXIrqAJHNL3bQDQWyzP5riJC0+Y3VW90uX272gLErfuK3XY
         mIxLRzGmSYl+SytZjfMQ7yvVYdkFNP3biZwqNy6cqn9VV4HRVuDt5QbbYfMfUaW+eTFD
         jlcjeI7XJ4dtGB2IFsETbc++3GHyuMw18fboMiNrw94XVIlQ7Bzbck8cvC/glVEuOqPn
         VwHF+6ApeweNMrKN3MI9CBHZyLYXZUrrQXrp15n7FOZWHQyMi8GtuEzWeKZdmKGWiEiR
         SvuCDkpYi9ftTsWEkkrLNhP6zbEyzfWLnG+f0xhau9sXNYxsuPOzCO8PqVILpfXw8PJF
         c+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577447; x=1798182247;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RG1VLiaKDhBB1GGJ5WutOgwqYsNvC36xrDglq9d6ahA=;
        b=QC3cKFdsA3c2M1egN+zUmt8TudCg3/kVo4pGKhWCoHMoJYUt8dEY3OywpxGU7ynari
         ntPcX2KDgwltJp261J23UU9HNbmcsy3C+wRlsvGgUEX6N7AnC1CKReddc1WqmuSIXd+R
         FzGb1+clOgWMFzrLrJOoSTcPOD3ox4zktPtzd/gC79TOBNjXrrWwapy0dhpRyQTjr1PP
         1OW9hrDsvclCGDkNLcFzvYWe6ehFMMFMxnLKb4Hp6BhfaOv8z9KI2GIaD17jmMC1VErd
         hXTjX32aK/DzX20SDvaNIuvWuRWu2hg87rL/Pc5vQHyaqOua2Yk5w9CFczUck1i5Blsw
         Dxow==
X-Forwarded-Encrypted: i=1; AL+hErGSTb/jVmSf7QF+yWf0Bbji6LmteKULZhtd22SIzVPfG6/NYmuoHXbz3nzw9VzncbnvegOkRdtcGcXOBXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW+DxTe2DrEHy10VmZLN0EkbDbDSdTkdtNi4pfKb4N2praGeFE
	JelUaZPN9akID1RJIikgH3ucMi5lR3wgL0FE7Z3R69nvgXljctnmCAEZFIx0xypq6RHLJQDvpdO
	utpjeAG2gcmby1Yb3t4uWUsktTUjRnWoQhNYj1yNb/5QSO7nXydjQnIsK1EBdEqGl+k4=
X-Gm-Gg: AZFdTZdQLgFdX0717RYrs5/A6BFb6uEpBNQinSjcwWIDxhG73d41x1abNxdWlQUqXAG
	qCVgI0o0+GnsnX3Rp7US6NkpD3/GVMJeECgwRRQulub5FTYABbQX0OqgyGHeXS7oohegewWJ/+l
	8riQokcDl70YRkN45UGuSO+Ai+rIqvCjaLNFmRTvERng/jQx5RTBLmBpPnGsGkMQjEJOKEK1D5H
	zB5HMcNuXAvRC27hywal9AlISuLR4eG/MBGJ830oXV99k2bo8xsOr1vbfZDskPVWYTV0oEvOO6o
	t5y7gE/LaH7zr7LrFW/EErq6ihZ1uZBAgmMraGjdImDG3QwHUqHhEuqxokvFT+b651vVWPBZwYE
	gkJM+WQMHB7sXva71x6BPgS5v6pIIuYxxkMdmun1TjfQeehv337JWkPN6BaTE28qIyr4q8epzhP
	QAsyKPilzVlg==
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a725d17a1mr5594118eec.14.1797577447279;
        Thu, 17 Dec 2026 23:04:07 -0800 (PST)
X-Received: by 2002:a05:7301:1f13:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a725d17a1mr5594078eec.14.1797577446610;
        Thu, 17 Dec 2026 23:04:06 -0800 (PST)
Received: from hu-mdsor-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm24930386eec.15.2026.12.17.23.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:04:06 -0800 (PST)
Date: Fri, 18 Dec 2026 12:33:56 +0530
From: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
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
Message-ID: <ayTa3JGM4YWLQx8t@hu-mdsor-hyd.qualcomm.com>
References: <20261021-lt9611c-v7-v18-0-4978b94896f1@oss.qualcomm.com>
 <20261021-lt9611c-v7-v18-2-4978b94896f1@oss.qualcomm.com>
 <179312387051.631593.2688359681409940856.b4-review@b4>
 <awNGzbNgIvPVe99r@hu-mdsor-hyd.qualcomm.com>
 <179727073298.265576.18304638759878635869.b4-reply@b4>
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
In-Reply-To: <179727073298.265576.18304638759878635869.b4-reply@b4>
X-Proofpoint-ORIG-GUID: tf59KXQzMwuaL89z-2PK2_6A5l0rtvgb
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24dae8 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Kz8-B0t5AAAA:8 a=EUspDBNiAAAA:8 a=FR80wcXoVNK13sH0kZUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=RuZk68QooNbwfxovefhk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX3qX9WpIxsE8o
 JNcRPNWt2PePjTw4NtxLGqUW5/rG/NPDDnUxQy9DmtgCC8409f0pxBSlDcg2NwwaSYeo5zC3PM9
 NHi5QvQ0se2zFctMBJXtGiyUHXkcFf3VMfpBEK6gcNXcnJWw1FlA+aF4EvQPmxiDtTbmnnEzPez
 a6K/1bpAqpycWPJaCp7YG9913dZ0URC/IWg9w/3V6MNrz7qiPw03pWygqw4GSGTFkC7BA1zkiC2
 wkA2reV1CEjaaDB0w8h8gOawM/igIUKTZ/Dnp43skgVyMd4JS8QZeqL22oCG2qf4z8BQTtt4HWS
 slfnidxa10aof6YOx00AdZvj1Dro98JjNrJI+Zzh/6odlWzkRVsJdCbXpAdnz+NpDRH3SMuDORJ
 0U7w5PdDymU0Ek0glH2pZXuYAY3oO3Vs5hXxvChtqPn2Asdqwb7WtMs1aWkJ+5wpH7W0991nb7B
 P7Nk14bryJfo4sPFqKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX+Y9lL70KgUNJ
 bkCnCIxur2k9sGadDWWHSUSFeCWKtISStIgnJM95zw7eHiLJbTeLOqUiFs1vy0D6SRsBGC/QXuL
 PkTuJ0t4KKqZv8rdbsgxY94VSnMiUFQ=
X-Proofpoint-GUID: tf59KXQzMwuaL89z-2PK2_6A5l0rtvgb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027

On Mon, Dec 14, 2026 at 06:52:12PM +0100, Luca Ceresoli wrote:
> On 2026-11-23 01:17 +0530, Mohit Dsor wrote:
> > On Tue, Oct 27, 2026 at 06:57:50PM +0100, Luca Ceresoli wrote:
> > > Hello,
> > >
> > > > LT9611C(EX/UXD) is an I2C-controlled chip that receives single or dual
> > > > port MIPI DSI and outputs HDMI. Differences in hardware features:
> > > > - LT9611C:   supports 1-port MIPI DSI to HDMI 1.4
> > > > - LT9611EX:  supports 2-port MIPI DSI to HDMI 1.4
> > > > - LT9611UXD: supports 2-port MIPI DSI to HDMI 1.4/2.0
> > > >
> > > > The driver supports:
> > > > - EDID read and mode filtering via custom MCU command protocol
> > > > - HPD detection and interrupt handling
> > > > - HDMI audio output via I2S
> > > > - Firmware upgrade via sysfs
> > > > - Dual DSI bonded mode for LT9611EX and LT9611UXD variants
> > > >
> > > > Signed-off-by: Sunyun Yang <syyang@lontium.com>
> > > > Co-developed-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > > Signed-off-by: Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > >
> > > > diff --git a/Documentation/ABI/testing/sysfs-lontium-firmware b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > > new file mode 100644
> > > > index 000000000000..8700933ba0f0
> > > > --- /dev/null
> > > > +++ b/Documentation/ABI/testing/sysfs-lontium-firmware
> > > > @@ -0,0 +1,10 @@
> > > > +What:		/sys/bus/i2c/drivers/<driver>/.../firmware
> > > > +Date:		July 2026
> > > > +KernelVersion:	7.3
> > >
> > > This should be 7.5 now.
> > Will be fixed in v19
> > >
> > > > +Contact:	Mohit Dsor <mohit.dsor@oss.qualcomm.com>
> > > > +Description:
> > > > +		Read: Returns the current firmware version loaded on the
> > > > +		Lontium bridge chip in hex format (e.g. "0x0105").
> > > > +
> > > > +		Write: Triggers a firmware upgrade of the chip using the
> > > > +		firmware file loaded via the firmware loader.
> > >
> > > Other then debugging, what is the use case for triggering a firmware
> > > upgrade? It seems to creates lots of complications in the code and exposes
> > > and race conditions (see sashiko-reported issues). Maybe starting with a
> > > simpler driver which loads only at probe time would help reviewing.
> > >
> > > In case that was discussed previously: sorry, I didn't find the discussion
> > > after a quick look at the (many!) previous iterations, can you point me to
> > > the exact thread?
> > The LT9611UXD ships with factory-flashed firmware that may contain bugs fixed in later Lontium releases. The sysfs trigger allows platform integrators to upgrade
> > firmware post-deployment (e.g. via a distro package shipping a new .bin file).
> 
> Sorry about the delay, but I'm still not sure about the use case.
> 
> Can't the probe function just get the firmware from /lib/firmware as usual
> and send it to the device, at probe time, before the device starts being
> used?
> 
> The distros do take care of upgrading the linux-firmware packages.
> 
> What am I missing here?
The LT9611C MCU has internal flash memory — the firmware is written permanently into the chip's onboard flash, not loaded to
RAM at each boot. So request_firmware() here is not the typical "load firmware before device is used" pattern — it's a
flash-write operation.

At probe, the driver checks the version stored in the chip's flash:
- If version == 0 (factory-blank flash), it provisions the chip from the file in /lib/firmware.
- If version != 0, the chip is already running firmware and there's no need to reflash — doing so unconditionally would add
  significant probe latency and risk disrupting an already-functional chip.

The sysfs firmware attribute exists for the upgrade-after-provision case: when a distro ships a newer linux-firmware package
with a newer lt9611c_fw.bin, the user/distro script can trigger a reflash via the sysfs attribute. The driver intentionally
does not auto-upgrade at probe because comparing file version vs chip version would add I2C reads and complicate error
handling, with the upgrade being a disruptive flash-erase/write cycle.

> 
> Luca
> 
