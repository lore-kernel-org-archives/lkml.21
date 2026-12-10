Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925624;
	b=vyhlrtWJG2j1PfVvwpXKFl9B7Iiy+K/xMNEXcMmYSFFSaYF6WQ3n+BXVonGLATKHgtVt
	 ur+KD4OXX5stH3Rzc4jUsFiyi0t+Bt8WrbxVCd50ZD2seuocGy734IbbrJN7ydDQt7ve5
	 Hk4GUTSMVvhrrDjMkr78aWeBIpUMYAEV9RVmfHOT/pKphc85utqfn9u/aoDiTc+uX8x37
	 1PB2KKDN/8EcmrefG1EazXSroPBBTXrRXt0dKdNCD6T3OCNj8Gp+bLZBk2JlkuJ6exdQA
	 uCuBs5Iva/iWrHYG6dAyIWScfix+L6YU0RpPEViDTkxdpo54uxBv7VCYwWKCSEc3Xfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
	b=j0PKSdNzPKCqFPSAbLiZeeQPyJMR9f3iwKwgkI5GEANuuMWnYSO9f8BV2vfwjKtn2h1w
	 hUinz334f0zDmqZeXRZUpMgF6sMFtenlqYgnDS9P6MHESG/roSpJe6NSriOep5dwgLQIm
	 LFx9SYdmoSkrFeV9xHLX+4qFBlyNrpJUIpTTbSBjPWQiT+fRwvFNI9S0HEl5Jil+G3pvS
	 AKTjTKfxquZxqzdIGs5ULENp3yODnUI93dZhk3qKCOaf9DSxSD3s5gIVenLIahpLsvpZM
	 5eAQi4c2lMHsrH2pYhqIC2rQAoRk48U955jw/8ZVJiBIshf1SFpRslsQ7RukTIJmT/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bij0amyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298FB606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298FB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bij0amyd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFuMVJ2667656
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=; b=Hh6OteUpkK2J+PN2
	97wcRKyxjs7ZM9/z+WTTK82+B1+ty1pzQG3Qheul0j0TN3PmbfbVZVsMUPl5mrGP
	GuRpnoXoPTbqKi30o5HyRDsEaIs+BZZ+qGIMykiVlDrDF3HYCRxzEwBU/zc13BpN
	8DqtLC+Es5XapN2W4bAG4SXdPrHCH9S3XdF3tFuvV+t6xvUuZDS66XgLDB/SkpIb
	6M8p7xzzmNsAqydo864bXZBtLf1qirx/Z3GTLvVo0X2t3UJ2DfLt4HG19WV05ag5
	2oqVYYlx73bR/L2dz7ozqLkLZDc+bY8QLbflOQL9u0BF+6o5RvvWYszdR9i+3Vhu
	lCvnyw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s267a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso47875a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925623; cv=none;
        d=google.com; s=arc-20260327;
        b=hWaPruKNeo911LzSgI9tH9ywnHQym61hekxjkXGY9mt/TdGzZPYNaQKLkzZ9Yt1gG6
         +lIrl84q1/9WML2UuynnaCFxio4Ybrxxy21Z4cwe8AOw5ymFBr3vpG5/xSdv6/0DKEXc
         c0ep5UfG7W022Degh1ghNGmdMwCbYaHTXe77k2qBDH7dmYSU+Ga/HBuWRH3I0OZgSfiF
         MiEKH5RLSxTHsbCtdaN73lLjBVLf3dUYT61BUhRhhvVzdaguno5CCVPLjMtTad/HUYbP
         OaHVCF6VJAcdACLljCo9FDguW8ItkiQYUDFam+5g9OMLVj8ZSrktHKg/zeYguvuGv8FU
         b8jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        fh=c46vS0jAEP+xXqyubyLmGA7bvlBbmna18XdT22db3g8=;
        b=SXjA4l7eBVnwu1NQNAADpN/vo8FA3XeKVR86HY5Fy2tbQ6IqmqHT4JtiYQNo1WZhyE
         l46n+oLf6eM7wGC85BW4a57yzCmaeD9hlmWwO6W2Rss4tuQpGUzuR5nrp0LbIksBYo0G
         MJ6/lvw8kvV0AG+k7uh0LThfo4E4BbuC1hpBPdbl3R69eirKIRF2CUi3kvcE1z1RYYgP
         Ch95iIod4Of7wenBpkIBYHgcigEIHZ7qEb+kDAtu+PXgFQW4oOQgVjbRqinykv8x60cS
         mM+Ug3CAQPxqRBWv0olLnQDBnopigc/D8dul5R6QJk/YhYb57HAUECnTcZyN8BYLDSON
         gU2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925623; x=1797530423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=Bij0amydlKJENcIxGsxb9K4ajRe9rOGFXVa781IwZBPF3ArI0LBW21nUx5BooSeQq+
         WZiKUGE7W9Au2OlLuqHh+saX32joaRaPp5pzlnEYwW6MU9aqn8P10LP0nnn/WW5CWWDq
         kAfCKA6uTF/bY4kPf/E3J/X8FNUANct5/VHU1TpoJS6M0UMoesDT7b3uktpDFETbBOqH
         B/sXO9RXH8ojuCSPTI1P8SYqqs+XXl59nct8/a+Ks2d2e4PmIsExu4Wb5AbTpaYGjng3
         dFNQYUOTu2UZohUuyD/cxAXQJzL90NB+vLJWpzrwpyf3SLqffUfMi+aVGTAsTVbXhyot
         2hFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925623; x=1797530423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=QbJOX+S7FcTs3lIwxkrMi6LZ9Xp10jDAnxrnZwLvh4KPMwAX/Uf1RKyiYmS3yLlOJO
         j50IMRzEkxh/4y2VyGs5jTvVV1TpeXSkpbQm7MFxAh/cWiSfPq3q6clrlKE8WO5iUbh6
         ka1xsEbza6fr5FaIoBxQtfLiCFygj//RORlliFGV4lneyBaopJnOq5dSrQn6v8PhDu6u
         vFFuADbITMn06vMZ2Ui14++ZyfLqFDB4/QXnOWVE2Bn/k6vrqVjRRIidx7LscwlaGFaU
         wyp7bTXKhsTaw4xNe3EUi33o6wPBxSo8FM8nhK5FDu9eKwBT79Eh50dj5XM7WwBVv59o
         IkdQ==
X-Forwarded-Encrypted: i=1; AL+hErHilvf1MAn7dTVuZd79Ufd1rEkz98Lq085XdLbVcqiJyzNrYulm8KFu8qFWwAkTYoSFRZdjcM8MJr1u3UM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBMb+F3r/38Fe4rx29bv3kSlVmuy1ChQWFsXkdJjT7VCOfs4Rs
	QCm/1NY1y4Y91JwC5EqaUbe2DvHxa95Bm5sjCJ8/0miQgvgZfgTcuCK2QhDeY4gsi+8e4dAGdTa
	teqYeHc74qA5RTBZ2Mj9IpRjRVqXQ3yxE3/0AismbxW+pCt5ChkQB0pZU6m8Pa7vzfrm2t4ft0H
	KzPuanmxlkspcaMb1d/yTBgFKE2mKzx/ZZ4yJr6rR65g==
X-Gm-Gg: AZFdTZfYomRrV9khkQ+FMqve0OgMNVDHrnURkCmfLIMIRwf/7ZfX1iYdZx9e5xEtlo6
	5hVRO0oWQZZRXDb/tHJLc4B712plQDtxrZ/HHGku4iffwoN5JgNnoOCZNZ1N0oGvhhy0ztE8niF
	m3tf7Z8RImFl1pWqte6Pe5vQZSAC+09yYocg/CCZAitaE=
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b89d056cdfmr1972334a91.39.1796925622627;
        Thu, 10 Dec 2026 10:00:22 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id
 98e67ed59e1d1-3b89d056cdfmr1972301a91.39.1796925621675; Thu, 10 Dec 2026
 10:00:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:09 +0100
X-Gm-Features: Aa3M54oY3G4aqrg2Dr39BpULJwJ2z3Gu6ikyOns3445SSZkHQrrHFSwR2fr-838
Message-ID: <CAPx+jO_WYCfODxTDoyHaQ5SA6uYsWMdraa54TN9Yge4gvFAyjA@mail.gmail.com>
Subject: Re: [PATCH v4] pmdomain: rockchip: remove subdomain links before the
 domains on error
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        Kevin Hilman <khilman@linaro.org>, Caesar Wang <wxt@rock-chips.com>,
        Elaine Zhang <zhangqing@rock-chips.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>, Igor Pecovnik <igor@armbian.com>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX+QEG4devjfbx
 dym6VGs+DWjqwpTA6f0RaW4VssYC9NrIMiijN0AFkLyTG6oKEfYSZPPqWXrtOzDOZxK49pNkyXz
 Lj6iVNRh8Ea8L/uBUFzX/ifJX9SXEx+GJNc2x6UMudbKm7O2yQgbYliK3mXEur0y/gkPB+tc42E
 32T5mxWFlUqxGGYkuUeqtMKik9Rhc4P6rC0uIkaPLbifNm6Bf+0IJQwOss3Mlj1xfHdva63ptxE
 d0pAkYP0CWKrrtMGu9Y3Iq7MaTNSUXPpEE0qMFQNh1hItllseknEXIggurP0IeGGIWHl6TetN4h
 UBt0oY6gwarxuZGDtYZVygWD/TCzCWWs8715JH4xEAcZDIGapFxzyGHwK7rdvbKylMyC01tfPFT
 tCt8tGVmrMOBN2fwOekXzwxwKv/I61nic28NtldSUW2n9Ei9tDNqFfZud2AS0dQmzG2+H+JuWGs
 IQ95rDhalLFqnIPBIsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX8iZkaDGbrz47
 b33Mst81SQIV7wfLwDTVeBSdaBPunvMGxPmXZEdrfgeTEiioqfxdXfj33WSOyZxyZ1U6q9DW2+j
 AHgEjMTla6IjiTwB+/mmiAldjlN3604=
X-Proofpoint-ORIG-GUID: fPh_jTswxjMyb-46Ujc3PbUQYPZWZvWW
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ae8b7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=AoSjsy3fDKdT2xN3wboA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: fPh_jTswxjMyb-46Ujc3PbUQYPZWZvWW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> When probe fails after some domains were registered, the cleanup calls
> pm_genpd_remove() in domain id order. That fails with -EBUSY for every
> domain that is still a parent. Reversing the order does not help: on
> RK3588 RKVDEC0/1 have a parent with a lower and one with a higher id.
> devm then frees those domains while they are still on gpd_list.
>
> Remove the parent/child links first, depth first over the DT nodes.
>
> Fixes: 79d12b7a7f22 ("soc: rockchip: power-domain: use pm_genpd_remove in=
 error cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe



> ---
> Tested as v1 (same code) on an Orange Pi 5 (RK3588S), v7.3 based
> kernel, with a test device tree that makes the PD_FEC clock appear late:
> no freed domain left on gpd_list, and the controller binds later with
> all 26 domains. The rebase is build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
> Changes in v4:
> - Rebased on the pmdomain fixes branch
> - Fix only; the pm_qos error code and dev_err_probe() changes go to next
>   separately
> - Dropped "don't report probe deferral as an error": Yao Zi's patch in
>   next covers part of it, the cleanup series the rest
> - Link to v3: https://patch.msgid.link/20261113-pmdomain-rockchip-v3-0-b7=
039ca30b87@gmail.com
> ---
>  drivers/pmdomain/rockchip/pm-domains.c | 33 ++++++++++++++++++++++++++++=
+++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index 563614a7bf66..81a9163b43cc 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c
> @@ -993,12 +993,45 @@ static void rockchip_pm_remove_one_domain(struct ro=
ckchip_pm_domain *pd)
>         /* devm will free our memory */
>  }
>
> +static struct generic_pm_domain *
> +rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *=
node)
> +{
> +       u32 id;
> +
> +       if (of_property_read_u32(node, "reg", &id) ||
> +           id >=3D pmu->genpd_data.num_domains)
> +               return NULL;
> +
> +       return pmu->genpd_data.domains[id];
> +}
> +
> +/* Remove the links depth first, so each child has no subdomains left. *=
/
> +static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
> +                                         struct device_node *parent)
> +{
> +       struct generic_pm_domain *parent_domain, *child_domain;
> +
> +       parent_domain =3D rockchip_pm_node_to_genpd(pmu, parent);
> +
> +       for_each_child_of_node_scoped(parent, np) {
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
> +               child_domain =3D rockchip_pm_node_to_genpd(pmu, np);
> +               if (parent_domain && child_domain)
> +                       pm_genpd_remove_subdomain(parent_domain, child_do=
main);
> +       }
> +}
> +
>  static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
>  {
>         struct generic_pm_domain *genpd;
>         struct rockchip_pm_domain *pd;
>         int i;
>
> +       /* pm_genpd_remove() refuses a domain that still has subdomains *=
/
> +       for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
>         for (i =3D 0; i < pmu->genpd_data.num_domains; i++) {
>                 genpd =3D pmu->genpd_data.domains[i];
>                 if (genpd) {
>
> ---
> base-commit: faa6cd23f6269990b09ec63849239aae5cdb238b
> change-id: 20261110-pmdomain-rockchip-3497a2e7fdf5
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>
