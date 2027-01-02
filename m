Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874295;
	b=mD6BrgG4dQORKfkE+MXat7kuKO89rHHS8qnlpWwvMCDeX4FvZ0vu5rNevnua7E30cwcq
	 jbdtoojvdcYhqb5UCJcagPCEvcOFoVJODCNLUs22ekHzyoG1fJdXXge65FZOSFd+iLP9M
	 glx1+7N07FGx9y1weORblqb6sgOwN1YxxMay28SPWVY2BHzUmk0bf0EFSQskPCxueHTJ/
	 D1viKPtSjSqWDL6tj1lD41agApUFkaiuFwyV8z0v8FTwRaOb+MD/w2eBwVphnXKtSMbBM
	 SGz3iMTjOKVsUy8YNgCW1F5no67pXtXeGUpGOZ9IMIAJ0AbZk9eIfw3437Rz6ztUqyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qJ1NwRPe2ZeRfeCGHHwyKpvvDvv6sq9JQITxmgnlq9c=;
	b=XytHO4aa4m3oKpHv7kqluP9pNg5v7kKWiwaXFRQYYi62+kX74hQeeuM+R9ikbmMBPFgH
	 WrNPf/3i02WcAC4CRcCgVs94Lk60khYYRkTeF6AH5ubKxqcV1ZcC212n7zTAc20n5f1AJ
	 5uERkqvzM1r/f0DBv/jimGjPZL6ALHjZUlcNPAR7YeRGlJ6Tb4mjrVfNuyLvSOttTwvTY
	 ZxAls/ocfVPjsToS1ZNzqIovmWvSFPaX3qXnWNJRS8CQ85CEjoOWcydFd0tCKr+eZ5Arl
	 reOH//ZjDkFXN465M+CHlMFtYqsnSbUBsFkm4/mtyyE4px/dDdDq8ueKkr2A+TdyMtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mJnXmweJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5gbowiQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78907606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78907606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mJnXmweJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5gbowiQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026js5h006742
	for <linux-kernel@vger.kernel.org>; Sat, 2 Jan 2027 07:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qJ1NwRPe2ZeRfeCGHHwyKp
	vvDvv6sq9JQITxmgnlq9c=; b=mJnXmweJ/TvPw73Qpc8Y/nKzM1afjgwhk/N58r
	av/AwQpb1xtHXYZnUZ1UfMfU4wqVVOUQ4DAVrSCuG7AKxNHAmuEoIhyfq41GdiV4
	XtT/+4qFzb5xulanVfULKZLCqaj/Xo+SIbM7e+7VgaDiTKYZO6WADCwcl2MzWfMf
	aB06c+55z6ntCXcUnGzSXDOdz1txjoHm+Rha7wM7VZRqH0/Qp9e4DQ7pEvy0DCem
	LMTLL7GDQa+J4KdGgHLEaYp1vQlD+6pc8Gd2Kz8rMTrfreMTnXmy0je9gwkAHk7M
	E5UzVu0ILuOz+kPfg2RvacxGrqbKQgt5Zp7goGjJuie5LQZQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxth9g6d3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 07:18:13 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso6788857b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874293; x=1799479093; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qJ1NwRPe2ZeRfeCGHHwyKpvvDvv6sq9JQITxmgnlq9c=;
        b=D5gbowiQlAE068jl9sp8ZQt65Zm8uYv3XX7aWQnNjylbIaKfI4IFEG94kydWvyz7YT
         nHBUqj8hYCNGnHzE4P6fCqI/oMC7KTWOpqSviuVety0TexvgLhZG6TSPiR06GjLwFmei
         0Ljzibt6zl4jCt1yjIVViokM+/g+Pg6BhD0fgKZrN9nQLSkMZom052iuwEpntaRSrjZ0
         0KQ/FrmrkZ2GN1E4bTDyUGz5roI1GLQ4+rmNqrIeSUqEahFxPWzHMwnM5mZjreP2ofBs
         Wxee/i2BZHAzDhsBCeR3enGL9mPKh/jpwJB6RxDXap7szWfEKav1byBbiqMNk1r5T5l3
         B6nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874293; x=1799479093;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qJ1NwRPe2ZeRfeCGHHwyKpvvDvv6sq9JQITxmgnlq9c=;
        b=kqwrCGRVCeAsBkYzvu09o6O9MvUG9VSG/YVnf0csn7E7ocslISLjbJ/9tJLAi63l98
         fSoXKnx/lIBlp2rScCuzmgUXot+WxBsS2D2X4P/Zr9uttOd40JRSHd8WRGFpjlvbQSh/
         xeBJsUoqFsaUq3btMIddtG6O3OqHOldI1dfCTJUk0i0MNoGb1zhpwH6/0v9+hjtPC8i1
         yqbICKTtpbLgtMe50nNLIW12IAs0BDZs21WWgKLKytBbQaBCXjZI1Z59tSrqrB1zFRX8
         DU9hbiqJy4gKwmzIw08ADOhUB2DlgavpiS0H7nvqXw9PkZue+DAVdeDbUoZp3ALY9asF
         40lg==
X-Forwarded-Encrypted: i=1; AL+hErGJU5p7UmsxECppXd8xTZBGgOXu4F9XZZKlfyxlVBpQtQHDBfsSEM4mLqyyiyseFfpA05FvxktXIu9TG/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH73PIEsg7FJMFTncHHEp6b/fiB66HngMN5Dw8YGiQPq6i4fVFl
	nhrzAH2nXgtkdWdzFkbMmd+rX/ORRJ2DzbTYUmoQoop/4+ERGGvSOv/1D3dqxQFUUkAxJKtgunD
	H4rRmh5AD0i5EQNvs6NiLq+iM8K6rXtdL8XnfVg4pvXeC0evNRhKr3ZymtAXfSjDklA==
X-Gm-Gg: AZFdTZfq4Er0VpQ0GLCJyQ7D3mZ6LtMAuyUqI1Pk06/WRYe3Hx871hQlUh9tHA792ua
	Qt2A+Xn7OlBMvybz1ndrXSkFnisaygAScYQYQUy1hJGCvwDcxjPFquN9VOay/OCiUeKztXkLuqy
	gNKkc3rcK3e8QYzpUDzhX/xENu1elZnDoImgLAU6cRXnAvUj3+TqaZ0eZv+PFQRdhhLjaPy6o2x
	TmRaOSDzLiGQc3gQjHscFctyziYZJua/xNa5or4nIU/OM184KmjZ9gyKYBAt/B+C4IzTHHaEK7A
	rWkQSJAhQs8q+q7ugDVc/ym/uDEUzruYCGS6xlz3bq9h3oG6g2bzJTnvBytnhfq+ni+o3bDfe8j
	i88pyTuetC00doVR2kl/bTPILfUPv+i+HsG69Mf9VAwrXKTKHhaqlNoOTT2Q9+ccBLOnLIKH0ep
	bZYT5g5wEH1P9J3d/7iw==
X-Received: by 2002:a05:6a00:a1b:b0:8dc:cd0c:9197 with SMTP id d2e1a72fcca58-8f274bc8144mr25909772b3a.8.1798874292690;
        Fri, 01 Jan 2027 23:18:12 -0800 (PST)
X-Received: by 2002:a05:6a00:a1b:b0:8dc:cd0c:9197 with SMTP id d2e1a72fcca58-8f274bc8144mr25909726b3a.8.1798874291831;
        Fri, 01 Jan 2027 23:18:11 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:11 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Subject: [PATCH v18 0/6] power: reset: Introduce the Power State Change
 Reasons Recording (PSCRR) framework
Date: Sat, 02 Jan 2027 12:47:40 +0530
Message-Id: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJSkOGsC/23NQQ6CMBAF0KuQri3pFJiKK+9hXLSllUah2CpqC
 He3sDKRzST/Z+bNRKIJzkRyyCYSzOii830KsN9lRLeyvxjqmlQQzjiympd0iDoEaoPszMuHK21
 soQERKqwUSVdDMNa9V/J0Trl18eHDZ/0wAi71igFj4g9LC5TRAkuuuRDKKHX0Meb3p7xp33V5G
 mRBRxA/ENQbkEgQ1kaibmwpCtiA5nn+AgClucQBAQAA
X-Change-ID: 20260924-pscrr-framework-df3c1661565b
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Francesco Valla <francesco@valla.it>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX+pL3NpQqeD0n
 nBVrpjwDWyInJlT5rKfv1+Ol4GmlwVdsYgFKZXY18MVMlHeXvadQ0D4LDRbWX8olIyxL9GYntYa
 tvKSqnZGZz6j/uqAP2Ch05iZIOuDL3ysrzkGfMnEEpwYQ93+J8YizVn7MXq3A+dg589O5wgK/rN
 FAMYay/UvxccNszOB31yphMRc+ijnujKFS/XyMYf+RETA401nIGNTD+AyBs9L4gkWTec8rOJ36U
 DgWGzhmcaR/8cWp7nsbNxwV5bUvDBCZc5lFKCokWkN86dRWBmK2zaFNO/3ybQ//+AmMR03+8pzT
 25cezn/TBSMgRN9OjMs6P0ty35iNCY+U8YKydPu6J43EsSOnVSsE+xz5gO9uADKkbnWRcLVVaix
 HOsPKpzYr0z/w6+PAvYKFZAZjtlLmPT24tKJyvzwASlRdu0IyaML+if8iPU/VuhBFzRgyZdx7gO
 y4/D51kXW3kembitwmA==
X-Proofpoint-ORIG-GUID: cvj-YsLmrNtC2RM6wU-cCbAbQyMoozfE
X-Authority-Analysis: v=2.4 cv=Z495j3RA c=1 sm=1 tr=0 ts=6b38a4b5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=CLK3zoHpSqvGHLCE9XYA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: cvj-YsLmrNtC2RM6wU-cCbAbQyMoozfE
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX5nHo18rjP/De
 UgEFOLCgWUXPF5adageu49Dp5P/igFCfamuK40CFxe6vYuOwTndxW+3OQZMeSXJVjrqBeiT0sMq
 WLwbzbVlfv+3Ahd7Tg2FgIkvgvXrFI0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020028

Hello all,

A system power-state transition - a shutdown or a reboot - rarely has a
single, unambiguous cause, and no one component sees the whole picture: the
PMIC, the watchdog, the SoC reset registers, the bootloader and software each
only know their own part, so there is no single source of truth.

PSCRR gives these sources one central place to report side by side. Every
provider keeps its own view - several providers, and several reasons within a
provider, can be reported at once and are deliberately not collapsed into a
single "winning" cause (a bit of a minority report). On top of that it adds a
software-backed recorder, so software-detected reasons - under-voltage,
over-temperature, a watchdog pretimeout, a panic, a controlled reboot - are
captured too and survive into the next boot.

The NVMEM-cell binding a recorder needs to pick its storage is still
deadlocked, and several projects already need the framework, so this v13
posts the framework, its reboot/reason infrastructure and the sysfs
documentation only; the provider drivers (NVMEM, PMIC, ...) and the tests
follow separately once the binding is resolved. One built-in provider,
reporting the bootloader's device-tree /chosen/reset-source, is kept so the
framework is useful on its own without a new binding.

For followup drivers, see:
 https://github.com/olerem/linux-2.6/tree/v7.2/topic/pscr-v12

Changes in v18:
- regulator: core: fix regulator_handle_critical() triggering an emergency
  shutdown on non-fatal events, default case now returns (Sashiko).
- reboot: latch psc_first_reason atomically with try_cmpxchg() (Sashiko).
- Documentation: ABI: bump Date: fields to January 2027 (Sebastian Reichel).
- Update copyright years to 2025-2027 (Sebastian Reichel)
- Link to v17: https://lore.kernel.org/r/20261019-pscrr-framework-v17-0-69ea6cdf4731@oss.qualcomm.com

Changes in v17:
- Fix macsmc-power build failure reported by Kernel Test Robot due to
  hw_protection_trigger() API change.
- Add Reviewed-by tags from Bradley Morgan and Daniel Lezcano on the
  PSCRR framework patch.
- Link to v16: https://lore.kernel.org/r/20261007-pscrr-framework-v16-0-3642c277bebb@oss.qualcomm.com

Changes in v16:
- Add Reviewed-by tags from Bradley Morgan (patches 2-4) and Daniel
  Lezcano (patches 1-3).
- Drop the unused PSCR_MAX_REASON macro - Daniel Lezcano.
- Rename from "Invalid" to "Invalid reason" - Daniel Lezcano.
- Link to v15: https://lore.kernel.org/r/20260924-pscrr-framework-v15-0-7af87107e0d3@oss.qualcomm.com

Changes in v15:
- Add static_assert() to keep psc_reason_descs and PSCR_REASON_COUNT in sync.
- Fix pscrr error codes: use -EOPNOTSUPP for unsupported recording and -EINVAL
  for unsupported reasons.
- pscrr: add comments explaining safe lockless provider access in sysfs
  callbacks (Matti Vaittinen)
- Add Reviewed-by tags from Matti Vaittine.
- Link to v14: https://lore.kernel.org/r/20260921-pscrr-framework-v14-0-a16290003b7c@oss.qualcomm.com

Changes in v14:
- Ignore v13, it was mistakenly posted as a reply to Oleksij's v12
  patch series.

Changes in v13:
- Rework pscrr_provider_register() based on review feedback from Francesco Valla:
  move the pscrr_root check before allocation and narrow pscrr_lock scope.
- Carry the series forward with Faruque Ansari as author and Oleksij
  Rempel as co-developer, and vice versa where required.
- Link to v12: https://lore.kernel.org/r/20260731095959.296056-1-o.rempel@pengutronix.de

Changes in v12:
- Drop all provider drivers and their tests; post the framework alone. The
  NVMEM-cell binding a recorder needs to pick its storage is still
  deadlocked, and several projects already need the framework - so unblock
  the core now and let the providers (NVMEM, PMIC, ...) follow separately.
- Rework into a multi-provider design (per-provider /sys/kernel/pscrr/
  directories); add reason tokens and a built-in /chosen/reset-source
  provider.

Changes in v11:
- add missing break reported by kernel test robot <lkp@intel.com>

Changes in v10:
- add some add Reviewed-by tags
- regulator_handle_critical: set pscr = PSCR_UNKNOWN for default case
- make g_pscrr static

Changes in v9:
- Remove redundant pr_crit() messages before hw_protection_trigger()
- Replace psc_reason_to_str() switch with static const string array
- Mark psc_last_reason as static

Changes in v8:
- Use DEFINE_GUARD() and guard(g_pscrr) for scoped locking of the global
  pscrr_core struct
- Replace manual mutex_lock/unlock with automatic cleanup-based guard() usage
- Centralize backend and locking state in struct pscrr_core
- Prepare for future multi-backend support with clean encapsulation
- Improve sysfs documentation

Changes in v7:
- document expected values in sysfs documentation
- make write support optional

Changes in v6:
- add sysfs documentation
- push core part of the reset reason into kernel/reboot.c

Changes in v5:
- fix compile with NVMEM=n and potential issues with NVMEM=m

Changes in v4:
- fix compile with CONFIG_PSCRR=n

Changes in v3:
- rework to remove devicetree dependencies
- extend NVMEM to search devices and cells by names

Changes in v2:
- rename the framework from PSCR to PSCRR (last R is for Recorder)
- extend the power-on reason header and reuse it for the detected reason
- rebase on top of v6.8-rc1

Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
---
Faruque Ansari (6):
      power: Extend power_on_reason.h for upcoming PSCRR framework
      reboot: hw_protection_trigger: use standardized numeric shutdown/reboot reasons instead of strings
      reboot: add parsable tokens for power state change reasons
      reboot: extend psc_reason with power-on and reset causes
      power: reset: Introduce PSCR Recording Framework for Non-Volatile Storage
      Documentation: Add sysfs documentation for PSCRR

 Documentation/ABI/testing/sysfs-kernel-pscrr | 108 +++++
 MAINTAINERS                                  |  10 +
 drivers/platform/chrome/cros_ec_lpc.c        |   2 +-
 drivers/power/reset/Kconfig                  |   2 +
 drivers/power/reset/Makefile                 |   1 +
 drivers/power/reset/pscrr/Kconfig            |  33 ++
 drivers/power/reset/pscrr/Makefile           |   2 +
 drivers/power/reset/pscrr/pscrr.c            | 640 +++++++++++++++++++++++++++
 drivers/power/supply/macsmc-power.c          |   2 +-
 drivers/regulator/core.c                     |  16 +-
 drivers/regulator/irq_helpers.c              |   9 +-
 drivers/thermal/thermal_core.c               |   3 +-
 include/linux/power/power_on_reason.h        |   5 +
 include/linux/pscrr.h                        | 108 +++++
 include/linux/reboot.h                       | 108 ++++-
 kernel/reboot.c                              | 172 ++++++-
 16 files changed, 1198 insertions(+), 23 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260924-pscrr-framework-df3c1661565b

Best regards,
-- 
Faruque Ansari <faruque.ansari@oss.qualcomm.com>

