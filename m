Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055330;
	b=vNky1GuvAkgBUwYITfyod0YTfJH4YPS6oc9Ev7dO/FBlb6HNLfy0K7HOS2k0XlJAbHC9
	 VOz6k77O1T8493QFgzVHKWPDEqvalRbZIO7kr1Li3WZD96bUYludakDo74gyI3R+Wy206
	 x1C8ywjBYaHVW0U5RpISqD4kH9NLG4Y0KShCi9lt2ISXISx2KMLIKKIORqJgy7gFAihe7
	 gqS0dXK5A1yOIQHj7q4ia3cTNMlJL+xXZcBAfkWuGyeEPMcMTSi38o+FHLVpafsB+FVjt
	 swrZCrf9xg+QSHQKTgL7BuNCNIMyWXTYbq4IVnXDMGQl9ClVMS0yJ4GYBh6BF/sytBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
	b=bqxXyNuMC7nod2Cb2qkMHCPWf5kHB/BYTdMtKwAFtLk/PhANPSgPe3Zrv7vD6WKT3Izl
	 0lDFRzAWLUCOA1vAANos5ewrjIV5++Qo200hrCse2HbYm7sP17W2WwuJpmzJPUTCcxVal
	 6jUq38EmxtyzMB8rBo7gFPKTBjMyDcSmc3aAqXxOlGDarlXvq+ZIBI8syu9mYMv6ZTTla
	 aAjbb+mRmfoHVXI5FiMgjkSxJp8fIm8G/MshAFE2s4We94piEbP7sK7J+eQMx7jmaV30N
	 IZ7K8rf/R3KelbyeroozY2llvHZ9UCGzA/+jyXYEgFT9K8CO1lxi1M2zmoizdQew1RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cLRGsFay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03BB606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03BB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AlvVUahl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cLRGsFay
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjx262556731
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=; b=AlvVUahlTfuwK7mx
	Y5wKWIQFPbRKMM+wdvcpWdj4K5VhI72DxyCepiPhdF4awcrtsDHa+JsL89qBvcL6
	wYs1pY+EcHGPHv1C/g8ERFgXrDFAbk+OIgTNql8dEMohhq8karMpvKUQSiiMXSao
	35PJY/ANzcmpHx4jnJS75MK0k0fs25GHljjEC29FpD3o3CO0Jngn6KsnK96QSowx
	PWQv55lnaB4RZOb4MIt6M4ufEfR2hV28tMrn8t3R84MUmpcdTVX0sZARq43MVLDQ
	Mc061JYPAQTicRX7iTT+OlkoowbHfocJJqaUki2aMPHjcs0TIqH+yaZJzBzIza1r
	rR8nQQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wft434-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:28 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so6293726a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055328; cv=none;
        d=google.com; s=arc-20260327;
        b=WZrRiZn++ajBJvLQyDuWsbY3592TmmGxQBiqM2zrIqhI1kjj5jkjqSapMjNn63OarK
         YT/TF5CmfIXsEvnAUtZsQ7hhu266O0Ev1YbbiqTSBNHATiRcDRmU5lwwcHpyXr6sQhtS
         r/xHx7CiPgC1gVDW3h/2tATSG0+zWoQBDthTrq5AHzCkTFXtDX8Vq5sj2Wjki80W5QEY
         4InXOlf2fJdopRab21BvPYCEl/5TT64ZN9T78ed6xvRJ3G+0Q7hMO+SuUe0lbNF2krOz
         dtcTX3I9PjidI5uU4ej8D+vMOtf3Z86BWxK/CO1SKgPMGvsq24I/TvsqLycsmQDrwOQC
         xPkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        fh=rX0YDJx7ssTawlDxWW4naLOBfKh81d9vAvFQU8WHx8s=;
        b=q23mVzyEU2UobugkuaAgswgrpHyMFVfsRvNrclkIhEgxh/bQaYlfc+zQwE0AoioJLk
         d+NhsI8MKUm6n7tre+mflFwWyi3AmoyqUrLHhQhd5w8X8Y/yREFrT3/G/yGugxKH4vSK
         cwEJXvaXbLWeUUF2eOO1qYAhfVhXDdSUrWTZp/7JOUQrgsFauxcSC+WUBBoTNNokbZPE
         mawU6QBGsjnPiAdk3nB6t4oS5S1TwDXzkSbtE0E9+NGUPw9r499FmYVempfD3Qcm860w
         fsPktOox+wSB8E57Vy1x5/8OuTyWZP0cfIy6aLh1zE/fieNIdgAuPjrK/K4Qf16Y6Km1
         TLaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055328; x=1796660128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=cLRGsFayj3j9fH+4C3T5aEHTJSCNi97XPYTx/uxRcPXFRi+SsMfYh2dnFA7/smWq4a
         xpn6WAJsMAHrX4+bKFepNqh2u2CBo6EWZW72CJzwGinXW24R2ItJ0vNiqgPnKziACo5Y
         S50N/oR+FcDLm56PPGFgmqG7drah1KMOERYlH7fGtXLOqYRwQJNKHoMTMtNg/9woReJ+
         AA2UBWCUKaU6KMFgQlvBLzy5K7naVWLopxvfsPZ7RviT4glri+b9hm4ZJRPeSq+VYGNu
         MOWtU863nnu8u1LmBrv6I/SDwwD3RY4IKJgcHqRO1Z87DAxbVltpdc8oNhMS+ZDZ7Q2k
         4W2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055328; x=1796660128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeBYyxU1kOKZfH1qLz5DXizfSRdaMhVIvOERLmYDGJ8=;
        b=nx0nq1xyuiazZ+bZKHLlZS6pr4Z2gJ6SzNdO3TDwEot3/44ukrbICJLzFOj9kl2KZA
         EdcwmvbZPZHzOhT9s7JO1qAAZOXnVtFv7pYaLnh/SL6V5Ci6zESt2hPR62Pi3eq5cDul
         MVFiYLGBJKhGsokajRr+mu7Xzccfjzzuo/IjFXkW75DIXeNCCZhyG1iF0g5JzT3jzj28
         kcs9uu6q5CAkBlW9UjcI4Qu6WGW7CrsVlHjn/Ks67gR2tYViKi6JJkP4vRYHouCEheWc
         N++AsFKVN1J4q0MKzQaMIedRyXUetWereeROwAJwQ2EF28IqhMC1KDv8iDxuVKVzepMF
         ZlkQ==
X-Forwarded-Encrypted: i=1; AL+hErGBrDrhqDlUyAdEYB1xlB2QjX2h9gcoKSzDk94YhYvSa5MdeN5FbkUe1iiAE68SZmURknBDIj23vYXBuCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z98H9HpCWd3Do/hk8OGImgcToD8sMN8OKGVii8PbE2WiguRlPWU
	ayumrmuhq3xFx+c7stewKW9Np1Xt2/IyYoEk22sG95lqz77whoMnXJEdCg9UdleSNrVWqaj+G8h
	jS3lRboohIGJix10RXYy1vwpY5MkAjvuIsXICToZVDFsIYz9gms+vSPS/TiXeylQi61uX1a73sA
	V8g2zANZaewvH9ohtjyvCMoxbp2ZiBgbK8v6xaTRr5LA==
X-Gm-Gg: AZFdTZd2FwmgAtxnw46boANzbqqlM1kDOeV+KegxvhKoYJHz9iw7dnUwGbE/8c+/suP
	5UNamJ8U935JIHnSzPBCSf6HAFSwZjFmxw/Ofvi2+shdO30EMJ0+YQXxBjE2iLJvrsND1QZU7W3
	AGqvI55+dS87QcNeimkk7UmNMbKspsvsUrThbtp6OEp6PVP/OVCjUxlcGeuQ==
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b41c95e7bcmr30980464a91.50.1796055327871;
        Mon, 30 Nov 2026 08:15:27 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id
 98e67ed59e1d1-3b41c95e7bcmr30980415a91.50.1796055327423; Mon, 30 Nov 2026
 08:15:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113065859.i.967-kees@kernel.org>
In-Reply-To: <20261113065859.i.967-kees@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:15 +0100
X-Gm-Features: Aa3M54pXX7vU9qouPiA63ImH0xIPKd4wyA9dMmj7_Q4AxJykxW_CGZPc44B14YQ
Message-ID: <CAPx+jO-ZjKeZBwY2kcU1Nz-6PrYZAfMUUwFbCUBAE75zuEhyZQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: mmc_test: Set "cnt" to the allocated size explicitly
To: Kees Cook <kees@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        linux-mmc@vger.kernel.org, linux-hardening@vger.kernel.org,
        stable@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX9u6OFsP9Kq9Y
 zBk9aFqBocXNGSIKtfYnDbpZ0RCO/7NrXngpXBDQ8t0FIzI1HFSXChw0ymIbIsMn+PJDTyjvM8h
 A141kGFnNSZTJG34yrfl9k5AqvCf4Mg=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0da120 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=ifahejcEFcTRDaEeqccA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: wbe5sZcOjzFftLUk4Pvwojh52OFeQdIm
X-Proofpoint-GUID: wbe5sZcOjzFftLUk4Pvwojh52OFeQdIm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXzox2os6tsgUt
 VtWsifVGiEeKhkPztS1HDThrryujJy0sjALyeCp7VMpIEaAVz65uJ2azKfnT0KhkehXFvGnJS06
 v8llQg6cvDtelvHklvqR6sEmnmZexEDLTirV0u54FLcSn070sct2H8JXeWQC0bb2DpblVKzMRhY
 irCEKWKo3DbGesaNrbT0UgoeQk6CfpGmmmN/8s7BnhZMk9fDb2t3ser8S14n9Rg22axKI+erM4V
 BghPSD7jXNhBF8YitZKKRl++Nnd9RvYeUv9WprDBMdG7Eyj0Khh+kmiCHWjYdT9L/HgEzhB4chC
 fdPCvu3CJlIrs1ldzYEyLUUZWnfnbm1HUgT6twhKO+qeJh3vWFVn3G2xyPD/RqC5UfQKP/JFN5i
 zw6qscrf05wWctfYhfd7LWazgeSGSD4iLX/gBRW0APdYID9aEQsQsaRoHC0yf7rm9lMgUGKFxRT
 UjqEQO7D8m3FNJv4R1A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Fri, Nov 13, 2026 at 7:59=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> Since commit c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling
> after kzalloc_flex() conversion"), mmc_test_alloc_mem() bounds its fill
> loop with mem->cnt, relying on kzalloc_flex() to have set it to
> "max_segs". kzalloc_flex() only sets the __counted_by() counter when the
> compiler supports __builtin_counted_by_ref(). Otherwise mem->cnt is still
> zero after the first segment is stored.
>
> Set mem->cnt after the allocation, as that commit's description intends.
>
> Build tested ARCH=3Dx86_64 defconfig with CONFIG_MMC_TEST=3Dm and W=3D1, =
with
> GCC 16.2.0.
>
> Fixes: c35fac6481a1d ("mmc: mmc_test: Fix __counted_by handling after kza=
lloc_flex() conversion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kees Cook <kees@kernel.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/core/mmc_test.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/core/mmc_test.c b/drivers/mmc/core/mmc_test.c
> index 4dc16649e61d..aa30df9d33d8 100644
> --- a/drivers/mmc/core/mmc_test.c
> +++ b/drivers/mmc/core/mmc_test.c
> @@ -357,6 +357,7 @@ static struct mmc_test_mem *mmc_test_alloc_mem(unsign=
ed long min_sz,
>         mem =3D kzalloc_flex(*mem, arr, max_segs);
>         if (!mem)
>                 return NULL;
> +       mem->cnt =3D max_segs;
>
>         while (max_page_cnt) {
>                 struct page *page;
> --
> 2.55.0
>
