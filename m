Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261381;
	b=c3eK9yY9f1ulSt90ACsQijT1KvAEvoxHZZZoP/Lf1c2lbG15KG5TCq7ZSZyoXAET64TU
	 p1UCATsbQEl9kl+OeFhfkzVsFbwTvRLkuMzdf91diD/A1INWQ0fdL0g4Z6VSAyATQXBzB
	 49TxNeAdgwgrnl0Po5J0EHFId/l5yEQ/jEOMB+QL++pDqLQSshc+5+y2gvhzoO37LwoYo
	 WgXY6hQO2NnFB+xGINdU4vRsUtOGn7ybN/JxI1kTH1w5jeoRNUePSIMVsWupcp/LIqvBx
	 V0LcxtFlZ6tPBjyfGP15jZuQJla2c9m1hLV9dh7CoAYxzaAHuU8HnA+XpJRva5ML39Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
	b=2K/bBVzSyrVw27Q8Uy+maYPuc32U6S9SkQshJmdwOBi+jwKjvN44EmEa063tZigToIFX
	 6DYSCIn+USgHR3gcGtL3bWzDlDM7k3w8fLUrdNm7Vl6ZbHyxgS/yr/b+bGVBtDboZ6WzZ
	 s6rw0Pso3WDuxCujB9MEnfTAx7c5hCq//9wKD0ZdvWHnetY2FNniabbekLTlWMrDKmrdN
	 ExoVDJEIrcFmawit7zr8iUjLfIgCD/694K7914fEyoowaV8PiN1xS7DosmMLBKoNm9i0/
	 irQ7vr0yuhnMQIXt1E3abcOJYE/xQhsN+cMzFECw/6VDpC/K5FlsewlYuk3TDKMKofg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyJD8g9b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLHA64cN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0AE606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dyJD8g9b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLHA64cN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjw7W1132247
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=; b=dyJD8g9bh9Z/kPR6
	X36/h4TaLUOfpVAcK7GVdQ6rWP9gFotpb5U5bytReRIsZ0CmHNhvHaHLHsQ4QAhS
	6HSRF4H4hP0cecKbWSxDwbG4Tlscke6rSKyHlMvqBryszdX+fMVhadgYd4EMyJzn
	VtxNfT48e4nGBl0yNSN9fNWj9eTEtuDzNjMaq5b0m9qFNykTjBXcY0j6YXlv8VbS
	EcovPXbSJWVnyn0lEqBHXaIp6oBEVq3ZDVtRSbk94BFqH1lUxSb1Vij/xJyusdPJ
	MuOvW3sWL/Hc4HZ6B4Cq/LE5KcU1BmI1OMfac8jCh0e/sKL72FnBiIReTi+0NyOQ
	OKlhwA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphfvy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:16:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso33841645ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261379; cv=none;
        d=google.com; s=arc-20260327;
        b=YUw+5pqhrzAAwKHV/SgOidWkU3Qs0xRHyniKLBoZii9ZHE7rbgARdHkJKWvD8F6bEK
         T8QHiEsXxeIcMMvXsZuGfL6pv/FBOHewt2N0/iDZ8W6MQYb+ZwQtRJGfhUtQh8stn5jH
         Bp882gUucCq9Qgrgn+XaZ0qHTdsSpdFM/0vpiAQbMg444O7MrhfSHgbyFux/KxSpXfQJ
         kX/SGrw0Fwd8NUWyAt+RJ84LpGem2dnajkLBPtoUhVOkp7AwshtsMSaU2k4LgDfSI3LZ
         RSv3XFR1a7Orq+jOeag6XLV2VLz8+S0z/9JmWHE16JhLmk7qxKgtvCR+rmTIKO71y9KD
         xH0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        fh=MtNE9vnVcLjTo6bA+OoqA7/BHoXz1wh0TobbyNfnKWk=;
        b=M83wtPKiblrpA9gyyo9/2hSIAiMPqGH+n9u3IxLmBDU6EJGvXxzMIQnBlEE5WtW9mm
         wigflTgsZGcVn5UK+5db9xuw6Bl2tTpDNv4Ob03TUg37S+KM1eZj1NRMPRX1n9pDcMby
         NHd3ODylAaXASNvDkRM1zEcHIl9x8ExceAI4KKvxW12sZcJpEKJg+gGtceZAVVb4LqMS
         RxVMJU5AxgOCZ2Loq71lRGRoZa3RWjemJDNME6JNgFrYiZVjjakPF5C24FxVWw9dI0Uh
         SVtTXczQ6QB0YwwNGjKHiV2G4s4PB7Ll0xKtmxvdOVuKlH8MehIR8QyTl0foJ6sRj04z
         mf3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261379; x=1797866179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        b=ZLHA64cNd/maP54MFIdMOfxrsMrU2U/wOMF2WJVr+9X2iMm/08h2hWOHA8obT6qwkM
         wNO8/Td0M3YRu5LmFMvtBuCGPCY2WjlZai7jxU9gvvkdNP/URaVohX2hn7GbSkLgY0eI
         o+3DnGXalAXq734FRDANV0xFyv9DylwDrdEug0FMnmXngF85GFjP4zUO5LxjTTVensvu
         uYWF/W+2Wgk54yaZIreinmvLv5BvgYaEMR8WIu8y1ZKcwQZKoqt6NgBAyJiNwFUtI4Vv
         LbBcFMZXCtzhtsGGS6N/WuPLvVMrK61Ai4gY1DsvGBDroVHPv6BnxqrY3scQTmHpbtjn
         bYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261379; x=1797866179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsXWJiax0ET4ZnpIigV5a5C/NQLd3Yrkp2QtqMxXk6U=;
        b=dsmXSK3S5xDwpo751kKU4q07I1A4ruBhgbGCx1bnOgZNLlrN11QAYZYmcTEPmQQ/4h
         nLFsawk28i0SFQcTs6BnAucmJE2h8eSL1+8hqpkEJBOlKdfAOfdL973P3wOix1moYyD8
         1H9L9x7GkR1+GcNTQESlMlkKgJCMfBke5Z3Rx2mi4QL5kywMUHh4xzqNwMBX2nprtqCZ
         Kf5C73/mftOmOOCadmPNlErMJbS/GW75ZKGZR5yq9X57FqaSpWCoDGQG9lZJttDc+NGp
         rT0dppNO942dGN13+2rZdroaBnU1h1CUocYEMP8pNUDYC1a3hoJFxu7WmooZ2uUwrG8E
         nPTw==
X-Forwarded-Encrypted: i=1; AL+hErERoV/HLsmmXvQz6Xw7VjjwtU2S4mFzwjnBPQvqP+c2W8Ks8AZCd3Un61XbT+FshhU2yy51dAUCyM9yJTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XvHs2HO94dHFXXpcJcaAr2x0UsJ7WGBkkJcqcGsl3bvYmzCFW
	runYy56HXggyexPb9sz/K1dLQ+aMJ+RMpGiaEY/Bxd4kQXKwI/w0KBPLWLcKibklVKXK6xlvjXb
	7HjkAkN4bj3O2WcBvaBiOrgYuJNnXvzygS8hatHGqkkYgF7e8qLZ5VwestUEMipiAFjy8eXUVG2
	Br6Qxo/6YwGd6gxVYRp52wwsRUJU1i8/+HUCrQV6DSAw==
X-Gm-Gg: AZFdTZekeac5FtfwgmkXK3wyA7/Tw7ns2nsiq10568VvDfveGro0c/LRorchVzarLP9
	m3SnOTNJHtH6ALeGKj9NfH3ZPphCaZcerrC4DS/Af5vfBCAqNE/hf+uD+WvhBZ5rGDUBkq2eghx
	D6Ro2gDdf92g3K+C5XAJ70Z39n7Mf/2ca8j+ihcisPz6VP2i+86QykQh5kaJ69o0oinWl4
X-Received: by 2002:a17:902:d2d2:b0:2e9:64b9:a330 with SMTP id d9443c01a7336-2f49f57a322mr62913535ad.11.1797261379009;
        Mon, 14 Dec 2026 07:16:19 -0800 (PST)
X-Received: by 2002:a17:902:d2d2:b0:2e9:64b9:a330 with SMTP id
 d9443c01a7336-2f49f57a322mr62913185ad.11.1797261378547; Mon, 14 Dec 2026
 07:16:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com>
In-Reply-To: <20261127163447.238-1-shyckless@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:16:06 +0100
X-Gm-Features: Aa3M54qJ9StWqHQRQUv24r1jgmeLsxf8rE17lXzEc2FwzI-uMqKGKqEWR8qZ5O4
Message-ID: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Suyuan Wang <shyckless@gmail.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, konrad.dybcio@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX9KMue47Exruy
 xI7INQ+loJ/lBMmxYdJwmlhmBx4WWdEP4pljVOvOiBXthcZ0IJMfzBO0yYIExsci6XBt8gXmkRk
 JzkpMZBpN6qAnG4vbyvGIcmpg8D4HeyoFMvNr9etIwqOevSvxSkSF5etLMqA/6tLK20dePs162J
 GwDK+3Ku+XMD4Q0ySx1VV6NgaDELYkD+5C//iLpPUnPMvagrMRub01na6ePy5dH1Cl/6YfqBdHo
 Ymaq5pdxe/K5O3/hPnkqdKQiwPcDFpEw/RdlDvG3McR5vcudHhoiESRBpF5kQq32Rc1v/3vo1ME
 zG64LrgSDwY12lNvcF7zP3UWag1C3dVx8sA8kGHcAFu8QQTlu/gECGeesDpjppv6VqkaTXvEI8p
 GO1sgnKp+4tXn4uutvJIK0VtkhFsqJ1pRhrKa4GQp2DOc46Ot1aw9Git8Rez4+OodcDN0ZMYRD0
 igcCsqrqla5Ox6ZGuVA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200844 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=Tc4twOOBODc1yNlsKecA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: WcRKANjH1U-af7oOvXU3KUqlQmPgboel
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX24b/R69Jbn0f
 G1SZN/4seYIfhjMCBvOGTL8zJ6yz9A07JZQuvG5rvItWxD5SZShYc27NiOar9AzYvMF7pt8BSzq
 1zmYGhdfXelXHeeTIkiSKDDLeIg4hPo=
X-Proofpoint-GUID: WcRKANjH1U-af7oOvXU3KUqlQmPgboel
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140060

On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.com> w=
rote:
>
> From: Suyuan Wang <stevewong@hust.edu.cn>
>
> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> the SDR DLL config or resuming the ICE fails after the clocks have been
> enabled, the callback returns the error without undoing the clock
> enable. On the ICE error path the OPP performance vote also stays in
> place.
>
> The PM core then keeps the device in the suspended state, so
> sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> disables the clocks.
>
> On both error paths, disable the clocks first and only then drop the
> performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> never left running after the vote is gone. On the DLL error path the
> vote has not been taken again yet; the OPP core returns early in that
> case, so dropping it there is harmless.
>
> Found with a static analysis tool and checked by hand.
>
> Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gated =
dynamically")
> Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm64 (W=3D1, sparse). I don't have the hardware.
>
> sdhci_msm_runtime_suspend() also drops the vote before disabling the
> clocks. I left it alone to keep this fix small, and can send a separate
> patch for it if you want.
>
> Changes in v2:
> - Disable the clocks before dropping the OPP vote, and drop it with
>   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
>   touch the clock, and calling it first left the clock running without
>   the vote (Konrad)
> - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed65=
69f@gmail.com
> ---
>  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
> index 32b1bcba4..967843a30 100644
> --- a/drivers/mmc/host/sdhci-msm.c
> +++ b/drivers/mmc/host/sdhci-msm.c
> @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct device=
 *dev)
>         if (msm_host->restore_dll_config && msm_host->clk_rate) {
>                 ret =3D sdhci_msm_restore_sdr_dll_config(host);
>                 if (ret)
> -                       return ret;
> +                       goto err_disable_clks;
>         }
>
>         dev_pm_opp_set_rate(dev, msm_host->clk_rate);
>
>         ret =3D sdhci_msm_ice_resume(msm_host);
>         if (ret)
> -               return ret;
> +               goto err_disable_clks;
>
>         spin_lock_irqsave(&host->lock, flags);
>         host->runtime_suspended =3D false;
>         spin_unlock_irqrestore(&host->lock, flags);
>
>         return ret;
> +
> +err_disable_clks:
> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> +                                  msm_host->bulk_clks);
> +       /* Only drop the performance vote once the clocks are off. */
> +       dev_pm_opp_set_opp(dev, NULL);

Please use dev_pm_opp_set_rate() to be consistent with
sdhci_msm_runtime_suspend().

> +       return ret;
>  }
>
>  static int sdhci_msm_restore(struct device *dev)
> --
> 2.43.0
>

Kind regards
Uffe
