Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003129;
	b=aMX6XeqOPAMs8az6vPpsIqi1AMRBiSOcJnNASiwmFyAJX/atW/Y3k66YFeFSBD6pi6XR
	 xmbBr20ZrciZJkCVetZT86Mkge1dY5rEX1kVVshTegS1u0PzXynBs2OCAR5GKpj+hZUQF
	 sDmvDS2MG78vjj1fFEvVqB+YT0FnQph+y1O5eXGNjHUzw8vzId56+4jPYNRNOUVC+Fwkg
	 GXOaA9DhyHBI5CoBOTD/aFhfQQifmvqbFS51xFEC1C9CBE24tAzLWctKOIrkvqAeJ+e8y
	 Sq+Wp/2D5wW1krqdaEVB5VbSgEp3zTryinGVJdRZkMaAo/HUiUASmXAaS6PgOAFI0WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
	b=5lDoQ2U2HrIwYCa+FsrWeECsrVAoHvn+j54Ia3yGkTptxqQEoqmc+JYXea6Abt5m23Bl
	 JnvJ3gGMrqop/tTwDlHRSHJgN7fEl0DTQwz2f1sul66XJqrpGbCOk22g9q7fkUOtBEY3x
	 4HVwIx97KFBOrDR665UxXBJqjEDLFXw/cJyz5EsDs3a+dVvLNBxr7acOGbK7lP/sz5XDT
	 PEWPfUZJMcpe4OZggyC+kuGHT4cBYItzefr8sWXXFajnidV1X6QoR9gPaMxU56vhn79+v
	 Pn9N4FqzL5aipFzOTkYY+SHApoikbdPeiIuxCdp3R881FDDz2lQ6aBv2fnDoAxVVu8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO9GgVf6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0EA606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0EA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO9GgVf6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEwHhd1724466
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
	0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
	gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
	QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
	0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
	ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
	fsql+Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpb0h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso13127235ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003127; cv=none;
        d=google.com; s=arc-20260327;
        b=K7Pnszjg/n7OptMtudtEVOZGZB6Ygo3tvQfMyXfEnImwHcM/GWiLPbuqQdusYVO17N
         5myELkQg4CS3x8idaeLZw3nzl6Smef9nKOyjXQUvKLkjG21U2pVdMucfCEBJt1AZ/w3b
         +RaX8sygDlyHUyMYOfMI9kS5xlvojFoDkt2KAfs8POQs+8Vsfmyavb7LNBXb1bX7sN+J
         t8yRgb85SNrNXZg8JDSxYZM0j/8G4EcRwSvlWbASZh0GUoArfgHIKBQSbyP1YOfcJLNL
         fILuGjuAA0QsDOT0Z0M0Vqd8ybeo9tVTTRRWsTfM7dTFiOk2SIjK2808cvqCUAEC3xWv
         qkJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        fh=Rn9CwI+QEKI2qUxHSWd/hvZVNoRi8GLLFeV2WBS32bU=;
        b=mpxaYUeezTSUlWdI1SE62nCeTDrGvHi8p3gJrl364rvKD/OQvUfxoXmX/A98/Q42Ah
         8S9h0bK4PThUvnljnsI99/0yhpvjHsCaiVItDIdccg/4ceJqwbTgd3MZhrXpbX06PDMl
         5HWOCJQgaBrR0L/9qx96t3TrHdUiKg3tN2AvxOFlfmwk4TWwCkSnYiVC5xSgl+K7/6I1
         JXiAtAN4IUeQJKgD9GLgQOM+nZx32uF1xzH0R/m/2/8x5eZG1VILm0oqll9lvtlbOue5
         FQcLfTpjVtcavWBIxX8wQkqFYBBqweidk6jTaJC0XLCq/AK/Ku+KPoNc5DhIe9gm5Q5I
         jp0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003127; x=1797607927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=gO9GgVf6PHF1XQdrseXJpFt3wCBHcX/63V4c0anXfIh52A+5uTcwU9e6qQy0fVGIEs
         6L51yTC7uMmA9bIlYrhGrKY6z7VMdOxdqzsvDdP1X4gNY0OFXJtxznIJXIxXSfUAaLi0
         JYLk0hea+Xr/rcQOA4Yse6Vp8Pd0L1vCJQZWV/UYKgaR1RitTmq4AVkbuSuA7XzlfjMG
         d7JsXwk7IhWvEhWcl2WYRDWEj/aikm7UEY9Ttq8KSV7wdtvShKBniDsmOavn/a5eW+ms
         a25fOsuWkJAo1m5HgWOxWfk0rk0lUa7HeUtoWFrVpxrjCzqwITp1CxIMKD9SM16mtBbx
         uhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003127; x=1797607927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=v7BJ39UbV0Jis/EnDYcgdWeePMFz4ATND5NmCxYp/cOOSKbGsSAE01S+sY5TSpiZR9
         T3/KeKnK2opQHk6hn9q3i9xH7PhGYZELzq12K30HbxVdlbMtBTfXAo8pWG058LJU56XD
         Y5MMqw3wI6kx1/IZaYv7w7MIWplTxJkLlVJmLO/NAS5YmFvI5nZK+4rvMWsGTiohS8Gi
         QRQ5OFzTGl6zqFOgIH8UF4fdgjoiQwJgjZZux30Rn6ByAgptnahjqKNSjXRh5Ka+lGh9
         Aozocuoh5pSAML7t0YkmcKXuzdThLvtzYfW/dCFZ0dJwugA8rPJNGDNyfKbq3JbuEqmP
         0EGg==
X-Forwarded-Encrypted: i=1; AL+hErFqlH41aUIj70d9FKAbW1q6ogH+hTHzgivUq8Wp0Ipxnttdx++SyfATBPSMMAqmaiBjYbP7ikGRRnXYsKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1fClOzghpkdMumEj6gIvxDIvPV5pF8WcfXJHLwKBcaqX7fBKZ
	ca22D0MGCwxXAWIdJy7CBcNYDSdg6FDu22X0OcRYxmP/SJg62CAtrGah1cPFhpE9vplJLg+wOBc
	wbbUuJvOr2CT+LhWrNus5qG4YTcETp9W3daaUVZdH/UQ64Ohv6y1aFtALRz3i5+oIXb89VzN0wP
	05vcKVN7mtgM7srx/nN64TXBKYkmPF/FHH/cr2DrcsHg==
X-Gm-Gg: AZFdTZcP7AUCexJImkuOZoaoHgTckBJ8FI+PKZK3m8MplsYXcRAB2mSXb0CujxcZJhC
	hL9g94+lWWs4ttA3wblPTGLr5tFnJ4ThpQxp5r6KMj8alTvTwmpKyoqf0QMx6mSvFerUqGgUUsn
	H/5sd8WwFfwchHTzVRuAyX0qyyNMyZmixxsVjZ6iZNYQinlpUTVGOUrb7X8Ewmo2XiL+gs
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr34560475ad.4.1797003126394;
        Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com> <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXxuUv8pKAgYqk
 eMm3OBDNQLf7+E3qEjwpHOSc0/AdKD3jfa94ypOHr02CdGZOd8OmBCmlFFETkAlEyyMyJC3qNfK
 uDqW9jnLexq+D4cPd/NQs4twoB+MqGk=
X-Proofpoint-GUID: p9mubgm3_0jcfL-owd_4WBGAHtH9V0io
X-Proofpoint-ORIG-GUID: p9mubgm3_0jcfL-owd_4WBGAHtH9V0io
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX1GnndeP8AxSj
 QhR6vvQrPqrVwT9MfwB7GmQI0TEDkgsbbVPhPb8x1J30lkE83Md+A3ZhFk6bLt4i7p39Zu1hl5n
 1b57+JWG0AwpqAdvqrOhKxSTqaLKNu8n7I25LhGwRNgt2dHweaDQ4+fbWmFsFAOydjNnZWgcL31
 vsLNoegtsUCzrcbY1u512UOBT9DrJFMEKwMs7Zn/5Fu4lf5Sv0mJKkQZAqIawykUO2KQ1JsuDBq
 d8X6JgtbkbM4njEAt+TxZGTXCsLHXzszqN8eBZO2pspEIpCTLTON5rHWxatLrzC6aEfA2aqmNYe
 HqV0X7JbHUNvHbRsuNmoAUyhoLXVTSG2C/71jEssPRcCHU2Z0Se3Lmv5BB9sA8VDhB+lVpQdCqt
 m7CUR3tk43l1tgoVsFe4ne+1LTfRceZCKtKDTryxu/RUJEDDit3WmEYJjwXWIb8p7wyOxoAn7SQ
 /7lwfjNB71RCW4RCfkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Fri, Dec 11, 2026 at 4:05=E2=80=AFPM Neil Armstrong
<neil.armstrong@linaro.org> wrote:
>
> On 12/11/26 15:36, Ulf Hansson wrote:
> > On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
> > <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
> >>
> >> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >>
> >> When a power domain is found already powered on at probe time (typical=
ly
> >> the VPU domain left enabled by the bootloader), the driver registers t=
he
> >> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> >> meson_ee_pwrc_on(). As a result, the memory power-down bits of the dom=
ain
> >> are not touched.
> >>
> >> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> >> bootloader that enabled the VPU without waking every memory block
> >> leaves those memories powered down, and nothing in the genpd framework
> >> will wake them since pm_runtime_resume_and_get() is a no-op for an
> >> always-on domain.
> >>
> >> This is a preparatory change: a following patch drops the explicit
> >> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on t=
he
> >> power domain to power the HDMITX memory.
> >>
> >> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >
> > This looks like a standalone improvement for the pmdomain driver that
> > I could pick up for v7.5? Please let me know if you want me to queue
> > this.
>
> Yes please queue it, and add my:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks, done!
