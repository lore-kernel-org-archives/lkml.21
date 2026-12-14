Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265087;
	b=rdFwwOf/WJTU9x2GHeQNH9IHrSvaaxaBUMmbXhnKwPZXBNv6Luo80/OKLc1Lbj+tZWRi
	 K8xaKcS9TqCVXJ2FvKWtR7B7+RJbXdFl4QwudC0hjL0EOS0Rw+Vo4uMuCSgYD0MhzXhQY
	 I3t4KAQE6NXrIhNYIcDD31Hc21s3C+R3Y2QvIOf6ywoa+/LGr7MesNmavEyE67Tz+zGbu
	 B8nu+4HkR0HX87Gx29uJwsne2D4ZgH2koEuaey2n0EwuXa5Rf62gRSUvTm/3EKSanPmkA
	 FoqMx7b282P8D7ELtKrViJL2KjGe9v7l7hy5kWgddJLZekyn5aTMWdZqlr2fGz8l22g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
	b=Z+wagLnxDUkm+IpFRZTs/sYeiGsy8mXW+ChFDhFOohe1GTPZqvlEDf1eBhIKvdUowB6R
	 IlOEPJjpfQvgPr3hdGyjQ1iM8JjIfA9ob+aHLxAYY/XdxMTo+R7vFSuR0UuLawvSNBR0h
	 ntOoAGdqjyfTiOt8GWZ+fNQgYxtNfrT2bIJOYuDz+5OjAcWOnSmdBVyYv+xM/wDRxBk8K
	 yh83ak+P6NBClDOWxtaH0rVR9baQ4pIix3Ezc110ye/82/JAcxGoYXLmm3ZIyRf0e/79a
	 JPsfp5cYC3nrgwPCgcJwjtAl8dRT9Sq2LooOz8AEKjOOx1yAYFcRYWNv7lp4xhSoguw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRYlsA1y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2Aenenr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5744606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5744606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRYlsA1y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2Aenenr
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAs7U1862867
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=; b=jRYlsA1yg6RB1C2X
	NFCY86ZR0cPnaGyaswahawgrwmMXueqfuTpc1+IGrObt75gDnAlhGKhjplzvAm3m
	ElmVdB6LgS26RKvRI7JSqNIcR7bpTzLYMiORUDuXIUUib6rd+q9g5RHhlyemy6vD
	zrFhIOrtuBY0am1iqH5QPXGFgJ137/vjLWhtV7dNifsgcCLXG9Bfl7d3VbBw1g/I
	LyO2E4PWrUXEZHyoADl0MT6uTSoFmkUohd2hkJwznUn+Aye1rh7+DuBbrl2B0DaA
	kzVKLEp6K7sQaSNHFIXiDJ11POgPp466rMp+/1jJhyeJX6lCR03pGcoK1xMnQn4e
	KFf/hA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f98cx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:05 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so2310901a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:18:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265085; cv=none;
        d=google.com; s=arc-20260327;
        b=NUEAq2+EyTkxRuUodH6CQU3te3ezgMKrW40V/VsSWgBFF0QADfF0tjdoxNPbEat6CB
         XpUzMUfrFNUHZJ82rHz2HDpNMV1wtG3tCxX9kE9C9baYlc7ucJVT+ysSun23AzmD2SUz
         j8F6m2FgFkT7TrVqqhF9sePAbXJfzdygZiEPlhSALktqnKhe526J9dGrS/hP479TVRju
         2ZzUAYLO2fAQha1sx+mOInK9/zJDo8MXjiJskWYMyixMvOvGs9eNO15Rq2ok1cwDgaT2
         xjlh2Mi2POSfn5B4Hauc8NRkQloNyN3qrWTd5HMufg/dmomqX8h5sUxsDy2yG0sZ3vaw
         /NgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
        fh=uuBsWGAEDLICeeCOsdz//FEpN7rSIhXjK+h5FrwYpug=;
        b=Hb4iqUcMq/n7XEPulgKMZ/bz0TJtUTgyDMsB/WVgjOexgJ3g6vaJJFs93soeX203Gb
         Zim77CFbsxbnLr7JUbWjWX7VSTwPphEBFLzvxKwWr0C1UxLfRO0ywycYsjlJrq2vfC4Z
         R5DE4a9nbDLcuB1IkF19TuOltityvJEL+BT3JE8YwZHVGdkfeSiQJljweWXSuXGg6QAZ
         Saks4r/D+NLWloMIrZmboPFIKVLMCBLeue1HWQl2YGLq8kbKjeH4KGp2ltu00H9sbODa
         nvRS4s/BYcKFbN36HpwXg2VwVmYWl/Vekewa7knJ2AHBVE3B5Pj/fzVw/Ko/cxGHu2Px
         T2FQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265085; x=1797869885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
        b=E2AenenrYNvVNM9IIBbbc0gOuXI+CebTeybKgcRzlNrteqH0py2q6wKjZRh3X7eYZu
         1IcKsDY1o5zYVdDVNcTNQeIXFyj4kXmlCEpwuZ7l0XBSHokP+ykaofW+Dtd2Ep84p1ql
         JKxDOvY+X80IQnuzyPMEYlz1UR7GmYXFb3gE2waEfZqehXhTBgJl+RdSdFrSHAwTVXD5
         wkAJ2n4ypv6+9ee8PvaOtRcTew6ysAO6iV0bYTlbnFdQf/JMECBW24SXxIAN7Vsyh4bC
         ByBeKb9bOTbmnYj3LWcWlXd35KpTIlejnvr7Lgsy/wEsz7vTO2LrmGg5TMG/a3pSLA2L
         M2ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265085; x=1797869885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hprmOjzf6PSah9DByw0Odjit9LKQcEKlql1nMK6bmYk=;
        b=COA9WKWeQvfIygf5iifoaZ5tLGvFLIjAvNXNqy0mqzZ4KeqqcaYjESQTzs0KYHl88z
         DfqOGbCoBpushohohop7IA8irzXQocGIJGskxxERCuIGlSCGvBKjik5zM1qPPe9Yvb1E
         QJp6PJaSNJSfl3Fxr6l2lKMpNGJ7KX1xTeG20c1q0G8DqHCwJYZwNyBKPzAAO2xTPeU9
         ah81+bgw8s8Kzd6Jo0poK4zsgPwIrRF/BWv8Y/xtd0IhQ4wNzneR3U0DH8OtfgLK6acU
         iW6nfB+RbWUyc8b7EhlNvgylrN1XpttqAa7gFo92LVqv8Nl30QS7fu58f80sg2L+89mY
         hM0Q==
X-Forwarded-Encrypted: i=1; AL+hErFhsDzuOcu69GrYtPzKiFhBACzN5lH1M3wIMZuH3stlvfsFkt0gJy8LgldXRzB0gTxd6hdaFH2Zf8xQTUc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NUnBl2fhqH35t6z0MbEecI2j1yac4Cy0sRHpJps+z70wCtMv0
	HJf7TWxjYAqn2LNEFlzOKoFyFsRB+Z0TL44v7qRj1JXcPY5htrEHzb+1Osw3EAwTDXKEW+IcJP6
	PigFQO/pDVzXWQmioRMS9KsKOGUUiFuhihImyiEb8m1AWH1g7OgvL1aORz6rUrIlx5odmW3eV2I
	aPdTi/Pqg1Wc7yPKJfL8OGg5lke4kP/xJtJ5y+ty1ocQ==
X-Gm-Gg: AZFdTZfZ8JNCe7L2UElx57gfE50Q1RHx7IoZekeLgDPQCB/6yRLXVs1BZP3/ngDBqZO
	EqTaNw3j0AXKRSSOwu2i4XhVPlBCuQqw47C4WAYC8ukMJ/LMwgPR1VRIVzx3wpafbxPqCWDxTEg
	kHO9II/u+dCqyiSFeLnastD6sxjLUhrTAN3C7ZU8mZzZtDgtjveS62d59l/OH67Cyk4IU9
X-Received: by 2002:a05:6a21:9198:b0:41e:a0c0:1235 with SMTP id adf61e73a8af0-42341a26191mr5840534637.49.1797265084743;
        Mon, 14 Dec 2026 08:18:04 -0800 (PST)
X-Received: by 2002:a05:6a21:9198:b0:41e:a0c0:1235 with SMTP id
 adf61e73a8af0-42341a26191mr5840508637.49.1797265084305; Mon, 14 Dec 2026
 08:18:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
In-Reply-To: <tencent_AD6918D0E637A7B2AD5EAA6810724C57C705@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:52 +0100
X-Gm-Features: Aa3M54ogmvB_xSBcDrNs3rovolQBw_ixy7jmzH5Yk5lSCry5-Ddg4CHGDO5OBCA
Message-ID: <CAPx+jO_925A6-zKWofvnOHYLkB334_F9qewr6FaUJX+h4VeY1w@mail.gmail.com>
Subject: Re: [PATCH] mmc: sdhci-s3c: handle interface clock enable failures
To: Jiawen Liu <1298662399@qq.com>
Cc: Ben Dooks <ben-linux@fluff.org>, Jaehoon Chung <jh80.chung@samsung.com>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX2M34cBX12ZXJ
 3xhnphj75FaXdPfWarwcPn9Qk9HPfvTR385/vdB0wanbfhcWhlsoNE2w6ONESqiGN0h30ZYKIPU
 UQYxXi57XssOKmjkypd7LnkAo2B7BT+WnCaw8qYSEPtCh57HjD2CkkLZVvnGTehMKmFT0Pwf/cU
 lgPHmNF9AS/WKmPc+R7EcDvclFl7gX3J9HePObGO0zl2Ssn5Cx3Y3BvFB2qNHh594NM/WJgSZCC
 I9v6jhQV4cfWxZEYCVg/j9eI4Xvt4Syi8IrxHQGHyOilEIr+EyTkf8gFLI/YawcpkdZa4/MTtsq
 aTYrIhj6JZl4xhX+EAiE5mb2v9ICPUGBECxifq7Dua763NQReea/hVNICOQUyPqSztbW4U+lW8/
 cD2qEX4dWR6tYreR17kzY+fDkTxMcvzj6FUwtNHZIRN7Je+JOxn4PFxd9IGUUTZq40eSs/KzChO
 kJ9dRJSaYrzv6zIjLyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX4Y9QGSM1gong
 6JL+QJ3uR9tnXiUHbBNBpDqN8lZRNQapSjHWYibvOIi5xB1sCfx2U6Sw6Erp8Hh67iHe6aHsHdY
 lIybu4yk1u0e/Vh38BNp9ZO3zqBtPms=
X-Proofpoint-ORIG-GUID: 8ts9HtrKQ8m-aNavWdEVquAgrRlfX2ES
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2016bd cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=dZbOZ2KzAAAA:8 a=Bmm7XzFuK-6vwQyRbqIA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 8ts9HtrKQ8m-aNavWdEVquAgrRlfX2ES
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Sun, Nov 29, 2026 at 3:26=E2=80=AFPM Jiawen Liu <1298662399@qq.com> wrot=
e:
>
> sdhci_s3c_probe() ignores the result of enabling the hsmmc interface
> clock. The clock helper unwinds partial preparation on failure, but probe
> continues into controller setup without a successful enable. A later
> probe error also reaches cleanup that assumes the clock was enabled.
>
> Propagate the original error immediately and leave the successful-enable
> cleanup labels for paths that actually acquired the reference.
>
> Fixes: 0f310a057feb ("mmc: sdhci-s3c: use clk_prepare_enable and clk_disa=
ble_unprepare")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/sdhci-s3c.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/sdhci-s3c.c b/drivers/mmc/host/sdhci-s3c.c
> index ca6120adb21ed..e847ed93a42e9 100644
> --- a/drivers/mmc/host/sdhci-s3c.c
> +++ b/drivers/mmc/host/sdhci-s3c.c
> @@ -534,7 +534,9 @@ static int sdhci_s3c_probe(struct platform_device *pd=
ev)
>         }
>
>         /* enable the local io clock and keep it running for the moment. =
*/
> -       clk_prepare_enable(sc->clk_io);
> +       ret =3D clk_prepare_enable(sc->clk_io);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to enable io clock=
\n");
>
>         for (clks =3D 0, ptr =3D 0; ptr < MAX_BUS_CLK; ptr++) {
>                 char name[14];
> --
> 2.34.1
>
