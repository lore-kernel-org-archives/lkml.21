Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075032;
	b=HrxYFPJsGsOzv0rOhPHgBlFgfgobV9Oi58k+pyPZPTk1Gy2ai0tk29MhTVk0XtiHqC4w
	 Wu3wqJzjcV15Z4z/YYuw2oqvQ1c0hTqgFbt/5UJpsbus/bO9PLvdJ5O3c+lT+zjIrKNCq
	 iTvcnF3YGz7Smiz326iziVRGbhm4auKE4TopNcysqfSULnCyB0blDu5pd2cofS0ppX3pp
	 bhbW5zEAYCMaTl6+2vXSvlVC1HkEz/R50z5Ii1LxhugyymghH4o4c1rHMuD9XghG1NUv8
	 Tj/3xKyI/9IENkESSKGsN8mb/FKC3/lPYwMusa9eLab5FkllM5NxdYVcR21SROd/vnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
	b=lmQOOucCSw9ARzQ5RjSUB8R1jVVnRdAGGRybsEY+0ACMyJJznLwcBtSiQ0GTBAESEUTF
	 TlQrQnpP+bPg5bT14tWDzIcChWzc4XeUO0AqP09GcHlfnATWYJOxjIbie2YSjDFBOnMGm
	 wV+DFq1T7WyJUw1bk/bvWPKurE+TFrdDc6ZCiAeBHFXj3QzpP89HElogQANmrIobaLf86
	 a+bhjx/tZegcBfsjK8ip8xXc6eNGT7vSZMYs6O+RAuDaA36N8t+8CpS9TzwAuIGYf0ufl
	 mH2//q0cooQi7iyDJaKCB2NU7Ul5tcJT/cg6dhOcvJNllY2DnPxhZ4hIgS/Cn4Vx/Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bu2FKMp3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2QnyKKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DB9606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bu2FKMp3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z2QnyKKv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58gtL3807153
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:30:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=; b=bu2FKMp3tqAW6WMf
	uZPmrllBw4lr+XW7vSTjRn/0ruFZ2CtOmpA6EDHmiUJCityfeQgApXaYgZVR04HF
	Srr+dtQ+GO/J/V4glKQWiit21GLQpIp8ruWMKnOtmAnhsFqXTnFPb/lAs98qOZeH
	qksxgxWTs1aPNMYvDueqODmg/3KrwvckwbVNtaJ/UEKWIO9brZikyjv8WcqKmLgB
	AqKpR12uSGIsMXka6utfTx+MXZOT7HFg3LxonEmQr1GSFT5BQBuSDWXRa0yErSbz
	PbdtFj/h3S9rfUjI+zCrEYgUUGMMfuTOJ3Krw09AWh7Luty73AJFRjpcq3WiwZW3
	73/bEg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk60k47-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:30:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1288244a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:30:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075028; cv=none;
        d=google.com; s=arc-20260327;
        b=EEKmSfouaRZzjIYF4gHpqjgRUzg1D4KMpE+jiqhzuedzQvFXxukVpUiARiNkUXDYJb
         vuC4ufbmpIlO0OvwklStkrrkho/M284Mpbzzk7YKSbD9cb1K3DD+KO0LUNzyMJduX0pv
         lwuSPoyyd9cBd+iuXQqpFM1rX4ZnolzfI5dXwIBNObEMH2t1vjnlPoLKtqyGQ4cy1DW6
         UId51WuwzsmwpwoWXFSwDZdauUxQaxww/2Fg/MO98t+2zwjgGxZ3Me7RfhpW2J8cuSOE
         UAnv2m65No95r/4oLzTKv/7c/np6g3/Y1iDSeiDuXgHEeTaz7yuw2Q0Vw1I4zfs4rtai
         KDOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        fh=rBnPm1fjJ7Xr6DjW03hPW0XZvEXreeXQF6q1Lh/tZhQ=;
        b=LxTqHVlhHa+4oXFAUTTFx/VRPE9vrlzWWi6cGWpS5hfiJR+AxZtEUa77JeAGFXtKqf
         LPbD6OO0t3qS6kB02OkTNqEE53KJIGK+Uhwweqk5vmAGpAxN15X3FBz6dmXU2CiusVSi
         q8objoS3Y4DzuF/xsmrEbHU6KHATJqjZxRqGzw7eRsEw3if6EBZQBkNRPVrankQ/0FYM
         8IDYmCEpsF34TSQieK981fbV5lAEyimln5K8xdF0g6DWz6VS7gAbsgK4x1LUW+myLZpq
         WFJoqBbnMD27mWhqRDXWjkOHISeAKg2u7Y0bUV+/HSbyHqUq72XZtQt18D9i2uB9Qica
         kCQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797075028; x=1797679828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        b=Z2QnyKKvfvYDsLlxJ3sW2CLUtrKT3FCD4z1q2Ath8qQA5yobmfn5FOVydU7BnaHyam
         OW3NSiKB0eBBNpdtJfjsW9JRwBuXXYi45UYBttWLqMYOaVl98H0Egb3jmQ31G+eTVllt
         cF1cWq0b2XSsedU/hYinB2PV7wlWziRMMuc/5E9/TCRV4l9pUXDooQUGwGsvK87p8AqE
         9pVeYFZderZoNAtXTixmeI8PlhFf00XEPq1D9DxXfsDQZarrJprZqnWjghcLjrPvYg2s
         BP4hikcPYT0wtFRZXyNarPWj4dgrc2n4VG9BdCEdoQSrOh0yyyHh0MDo/F11F3vKpNmF
         tiuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075028; x=1797679828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        b=Kqdxr5OQMrVK9f4pMM8104A4zbetdSCcwAjtujemTFdPRxMRoFV6djVQJ7lZGybfeJ
         smFisYDFptD1MaKt+w5i1LF+0gtm4zCNnMbtU13MH+Hgjp7ytnF2s4iTxLklAiYIizKR
         sX3QlfoIqxbrwIe5OkLf+3gGEYWLFrLfO7anikM1Aw0y3g4fpFHE2l8V02Eag2TgZ1SC
         PgdQZWiXG2EzXoVrfSm9lCs/sfbQb9HrcV+zsdb+gl7U9jKFzEJfFf7MbCqictEgfpzJ
         vQ2eqqfaBQ5IJbNpfyYSboEZ9JHtrVQhtjvFIocc5ONFzN/LEZ5NwZETwBmEGi9exZft
         gAeA==
X-Forwarded-Encrypted: i=1; AL+hErF3ypFTdlIKk9sNytONDIoTWgtfP0KdJULoDcc1yvP3349cs50xjQqNhmmBZobxxap3lDJT55VECisNa7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z96+KksNGCVyAZT4dvGpVXzd/aluae663vxdtJFEbbR5hbNVckO
	FCw2NVDQ0jZ+NhP+Iu4UvktvNdnT/Qk/+VX+fyYkdGEqt7bwtkNzg8REQ1bvKegwRw9i8dSv4pj
	iIu+o9QPtILwDp73tX8V8qrK83fVCYYJBJiaQaZaCUq3RHlZaji60TIlNh8i3FIJiaS4WegM8q/
	7GSYrEDJOxYKdVgH2zVKA1WMKaKtizJ4ko9njsE3IiSw==
X-Gm-Gg: AZFdTZd/mIpC2v1KAYYe8IF88H6b2Kma/X7PTD9Hr/qrKICb3LtAjfcnnBPliDtjp1S
	xFo+NQjIRblrVymkrgrtvIcCghzoAdBLvVCRFgsOF47q4acTKn7IOKofcECmd51kGQTIrPs6SO6
	/p1feAq2OcxUL1aLuOm5VXk92+/TwD1M/JIjHkNH6QY2klqNgbS0sNvRkLkdiDgfpG+TQa
X-Received: by 2002:a05:6a20:7d8a:b0:41d:f389:7744 with SMTP id adf61e73a8af0-42341619447mr515720637.36.1797075028144;
        Sat, 12 Dec 2026 03:30:28 -0800 (PST)
X-Received: by 2002:a05:6a20:7d8a:b0:41d:f389:7744 with SMTP id
 adf61e73a8af0-42341619447mr515683637.36.1797075027564; Sat, 12 Dec 2026
 03:30:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
 <axsFEJe0WMpfkRtH@google.com> <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
 <axyS6z5thLT99u0h@google.com>
In-Reply-To: <axyS6z5thLT99u0h@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 12:30:15 +0100
X-Gm-Features: Aa3M54oG8i_G_t202fbp2ZVgb7pCgv2AfgroYTzt_23V0brLy58n1p-8Ok2o-Zg
Message-ID: <CAPx+jO8NzXegYghn5EB2_HKYDANHBBxDDj7qpVAGRqcgg-irZw@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0NSBTYWx0ZWRfXxFOLqp9aj9IP
 6KaxVKf2ffA9OEMwrytEuB9JBC1YhVA7E32Qpmihq30YN9yhd9kJ2NwdYfSTdAp/n1Kzqs4RYQC
 LzCZjOcuFXmimnXMejiYu7zIoJyRrEc9ogkx2qqP+twZjlb3KQ6uJFcR+4nrzK6vKK629vpiDk6
 P33eZcCcWC5jr9wHC8G1f7uvmTB/AQjtBtB2osWbdXc6fZmyvtSzFazhp7cMAojJjTT+bWHwEjG
 7kgXWvKIJmexCFWGnrC2Y3uiS8i0LJnQOYZYjEi5m/UYy5tJmxqVQGDbcK1MBH0RMXKvDA47BUX
 e8wJnurZFoDKLwRH+NkUm40w4mFhjfRa6v01+C4tFJOI8K4YfO439WiTpModug0EaSuJConbRiH
 6XZ876aqriE35hDqNFMBukbHXs8tsvfz2ndYzfPrBBUMxtERw/X7r5uEbpPORZE+F9+a5TFPyze
 S0S0A32BaJhp1Aor4Bw==
X-Proofpoint-GUID: JSzgR8qVZvqFF4dbHfFIr8LKTyA4Ulku
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0NSBTYWx0ZWRfX2ZIEsF9rOoo3
 P4qtqBrepZBmZAy7iXzSH8B/7UhjpVblpMZud19iwWJYdAIKA7GoKsMtuWOAh7YCF0++1Z2/qU0
 PfFvg9w+RyyJ7YSZQD1I4uUuI0AXG/0=
X-Proofpoint-ORIG-GUID: JSzgR8qVZvqFF4dbHfFIr8LKTyA4Ulku
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d3055 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=cm27Pg_UAAAA:8 a=LUV0FBgvgUD8V-vLLwYA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120045

On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Fri, Dec 11, 2026 at 11:55:19AM +0100, Ulf Hansson wrote:
> > On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > Hi Ulf,
> > >
> > > On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > > > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@c=
hromium.org> wrote:
> > > > >
> > > > > The Central Power Manager (CPM) is a co-processor on the Google T=
ensor
> > > > > SoCs, as used on Pixel phones. Among other features, CPM manages =
most of
> > > > > the power domains on these SoCs. We talk to the CPM over a pair o=
f
> > > > > mailboxes, and we hide many of these details beneath a
> > > > > cpm_send_message() API.
> > > > >
> > > > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > > > (SSWRP). SSWRPs and their sub-domains can be powered on and off b=
y
> > > > > interfacing with the Local Power and Clock Manager (LPCM) associa=
ted
> > > > > with each SSWRP. Thus, the power-domain mapping tends to consist =
of a
> > > > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings=
 are
> > > > > complicated enough we simply expose a single "power domain ID" in=
 the
> > > > > device tree binding, and figure out the rest of the details by pe=
r-SoC
> > > > > tables.
> > > > >
> > > > > Most of the complexity in this driver is in the hardware tables, =
and the
> > > > > mappings between domains.
> > > > >
> > > > > Because it may be useful both for reviewers familiar with the dow=
nstream
> > > > > Linux support for these devices, or for future developers looking=
 at
> > > > > adapting/improving/adding further features later on, it's worth n=
oting
> > > > > some major deviations from the downstream drivers:
> > > > >
> > > > >  * Use auxiliary_bus. The whole CPM-interface structure was rewor=
ked for
> > > > >    upstream Linux, so rather than a bunch of DT nodes and platfor=
m
> > > > >    devices, most/all CPM services are simply instantiated as auxi=
liary
> > > > >    devices from the CPM driver, and share the same CPM DT node.
> > > > >
> > > > >  * As a corollary to the DT restructuring: we eliminate the use o=
f
> > > > >    per-domain DT nodes. Downstream DTs would describe each power =
domain
> > > > >    as its own node (with #power-domain-cells =3D <0>), and a vari=
ety of
> > > > >    custom DT properties ("irq-safe", "always-on"). These are all =
encoded
> > > > >    in the driver's per-SoC tables instead, and devices simply use=
 a
> > > > >    single cell (power domain ID) to refer to which domain they us=
e.
> > > > >
> > > > >  * Use devm more heavily
> > > > >
> > > > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization t=
o avoid
> > > > >    excessive power-on latency during system resume. It required u=
nsound
> > > > >    overrides to basic genpd functionality. I assume it should be
> > > > >    replaced by more aggressive use of direct-complete eventually.
> > > > >
> > > > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > > > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > > > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually us=
ed
> > > > >    downstream.
> > > > >
> > > > >  * Drop debugfs test helpers
> > > > >
> > > > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during s=
ystem
> > > > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP=
 to the
> > > > >    SSWRP_AOC domain. This domain is for an "Always On Compute" su=
bsystem
> > > > >    on the SoC, but it also can be powered off temporarily for res=
et or
> > > > >    similar. Any drivers for this component should simply manage i=
ts
> > > > >    wakeup status properly, to ensure it stays "on" in the appropr=
iate
> > > > >    system suspend states.
> > > > >
> > > > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > > > ---
> > > > >
> > > > > Changes in v2:
> > > > >  * Move pmdomain per-SoC info from .h to .c file
> > > > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > > > >  * Restructure pmdomain SoC tables for simplicity and readability
> > > > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callbac=
k(),
> > > > >    ...)
> > >
> > >
> > > > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pm=
domain/google/cpm-power-lga.c
> > > > > new file mode 100644
> > > >
> > > > [...]
> > > >
> > > > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > > > +       [PD_SSWRP_AOC] =3D {
> > > > > +               .name =3D "sswrp-aoc-pd",
> > > > > +               .type =3D CPM_PD_LPB,
> > > > > +               .lpb_id =3D LPB_ID_AOC,
> > > > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > > > +               .on_at_init =3D true,
> > > > > +       },
> > > > > +       [PD_AOC_CORE] =3D {
> > > > > +               .name =3D "aoc-core-pd",
> > > > > +               .type =3D CPM_PD_LPCM,
> > > > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > > > +               .on_at_init =3D true,
> > > > > +               .parent_id =3D PD_SSWRP_AOC,
> > > >
> > > > I think it's better to model the PM domain hierarchy properly with
> > > > separate PM domains/genpds.
> > >
> > > To be clear, I think I'm already doing this? See how cpm-power.c
> > > registers all domains (pm_genpd_init()) and then for those with
> > > .parent_id, locates the proper parent and calls
> > > pm_genpd_add_subdomain().
> > >
> > > > Moreover, we have generic power domain DT
> > > > bindings to use to describe parent/childs domains, I think it would=
 be
> > > > better to use them rather than hard coding them here.
> > >
> > > May I ask: why? It feels like this complicates things (see below), an=
d
> > > I'm not sure where it really reduces hard coding or makes things more
> > > flexible -- we need fairly large tables of fixed per-SoC details in
> > > either case, but now we need to split them across DT and driver, and
> > > avoid any mismatches.
> > >
> > > Is the main advantage in utilizing shared registration code (at the
> > > expense of a more complex DT binding)?
> >
> > By describing them in DT, we can allow fw_devlink to see them and all
> > that comes with it.
>
> What are those benefits? Notably, I think you're not actually suggesting
> a new 'struct device' in here, and fw_devlink only operates at that
> level. So I don't think there are any new devlinks here that didn't
> already exist.

Genpd creates them for child nodes, but doesn't pay attention to
power-domains-child-ids, yet.

I was mostly thinking from a consumer point of view. I guess there
must be some consumers of these child power domains, right?

>
> > > > Please see the power-domains-child-ids DT property along with the
> > > > genpd of helper function of_genpd_add_child_ids().
> > >
> > > I'm not sure if I understand your full suggestion, so I'd like to map
> > > out what I'm interpreting, and see whether the implications make sens=
e.
> > >
> > > For the DT: it currently looks like:
> > >
> > >         cpm: power-controller {
> > >                 compatible =3D "google,lga-cpm";
> > >                 #power-domain-cells =3D <1>;
> > >                 #clock-cells =3D <1>;
> > >                 ...
> > >                 // potentially future additions, where CPM may contro=
l
> > >                 // an external PMIC or other components:
> > >                 pmic {
> > >                         ...
> > >                         regulators { ... };
> > >                         ...
> > >                 };
> > >         };
> > >
> > > I think you're essentially requesting:
> > >
> > >         cpm: system-controller {
> > >                 compatible =3D "google,lga-cpm";
> > >                 #clock-cells =3D <1>;
> > >                 ...
> > >                 cpm_pd: power-controller {
> > >                         // does this need its own 'compatible' ?
> > >
> > >                         #power-domain-cells =3D <1>;
> > >                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* =
~21 more entries */ ...;
> > >                         power-domains-child-ids =3D <PD_AOC_CORE>, /*=
 ~21 more entries */ ...;
> > >                 };
> >
> > No, this looks awkward. The node has a cyclic dependency to itself.
>
> Notably, the only current DTS user (commit d6ee7c681427 ("ARM: dts:
> ux500: Add power domains"), in linux-next) also has cyclic
> dependencies...

Oh, I will need to look at that, that's not how it supposed to be done.

>
> > Instead, the "cpm: system-controller" is probably the correct place to
> > specify the parent domain with a #power-domain-cells =3D <1>.
> >
> > Then for the child power domains, a child node in DT should be used.
> > Along the lines of:
> >
> > cpm_pd_child: power-controller {
> >       #power-domain-cells =3D <1>;
> >       power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...=
;
> >       power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */=
 ...;
> > };
>
> Hmm, I'm still not sure how that one will turn out. The hierarchy here
> is up to 4 levels deep, so that's a lot of new artificial
> power-controller nodes. And it means my genpd driver now has to
> dynamically walk its descendants to create a bunch of providers.

I see your concern. The part I am missing to better understand is the
consumer part. Don't we have consumers for any of these child power
domains?

>
> And it again makes it even harder for the clock driver to find the
> correct power controller node. (Or, perhaps I'm doing it all wrong in
> patch 4?)

I will have a look.

>
> All in all, it feels like power-domains-child-ids is most relevant for a
> cross-provider hierarchy, and not necessarily for an intra-provider
> hierarchy.
>
> > >
> > >                 // potentially future additions, where CPM may contro=
l
> > >                 // an external PMIC or other components:
> > >                 pmic {
> > >                         ...
> > >                 };
> > >         };
> > >
> > > Notably, this requires a new node because I do not want 'cpm' to have
> > > its own 'power-domains' property -- doing so would create ambiguity f=
or
> > > the other functions within this multi-device (i.e., it would appear t=
o
> > > be describing domains that should also attach to the clock controller=
,
> > > reset controller, irqchip, ...).
> >
> > Not sure what the problem is with that. We have plenty of cases where
> > a device node represents a provider of multiple types (clks,
> > power-domain, reset, etc).
>
> I was specifically talking about the 'power-domains' property, as placed
> on the same node as the clock controller.
>
> In such a case auxiliary_bus_probe() -> dev_pm_domain_attach() would
> (try to) attach those domains to all of the above devices, which is
> semantically wrong (even though it will fail, as there is likely more
> than 1 domain entry).
>
> But I see you were suggesting inventing new DT nodes for these
> sub-power-controllers. So that concern is not relevant.
>
> > In many of those case, it also make sense to spin of an auxiliary
> > device/driver per provider type from the parent platform driver.
> > Except that it makes sense from high level point of view, it also
> > allows us to put the clock driver in the clock subsystem and the
> > power-domain driver in pmdomain subsystem, for example. You should
> > probably do that here as well, if it makes sense of course.
>
> To be clear, this series already uses auxiliary devices for its genpd
> provider, clock, irqchip, and reset drivers.

That's great!

>
> > > Is this structure what you're looking for?
> > >
> > > If so:
> > >
> > > This adds a little complication to clock handling. CPM clocks have a
> > > dependency on power domains. This is easily expressed today, where
> > > clocks come from the same 'cpm' node and can simply look up their kno=
wn
> > > firmware-ID -> PD-ID mapping directly on the same node. Now, they nee=
d
> > > to find the 'cpm_pd' subnode for this. Doable, but would require
> > > teaching multiple drivers to memorize the 'power-controller' subnode
> > > name or some similar scheme. Is this what you'd like to see?
>
> I don't think you addressed this point. Specifically, see
> cpm_clk_attach_pd() in patch 4. This is much more difficult to do with
> your suggested DT structure.

I will have look and get back to you.

[...]

Kind regards
Uffe
