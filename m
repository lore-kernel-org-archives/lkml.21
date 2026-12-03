Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=GdtQ29mDInP6TLdh7+vmKVHBcY9+XpC3BB2CjAh2dx78fkGHMBFEP1fMj/oFiubyTYhF
	 kdRP4xYvEw0P/GsGxnb11CXLRHWcw8WoXHw5QZrdvXGGE+aVDYQtwTajOQL360aLAqh/Y
	 FCHmMLYvchBiLEiR4BUeyNMOP6djaRoU6LHarK1IvmT14ot71nd1iPTHTlla2C0ORfqh6
	 9dtFj7obHbQOUgf4FrZUKnixO5ZP4CHbbhcS9GD321HHcEp7aT44uW1xfBLlsnXVp+pIg
	 x9V190LDZ2SJJZKAYlCMfHsfEg23snT95mFEaIgoWbDekyTrS/pj9TK5muDely7cFcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=ph+ooKIvszXSjFNzkSGV+M4TCaYzbFa7epw97oEa3i0kEBh/ktfLVoNXSYTq6/JCm7/S
	 Iszts744IwoGj6HtzIq4D9dsDqCyiAl/TZaa8pLD5w2NQkK+haaDEvsx/Wj6PpFheHPIw
	 MKHm9yQE2TIMateYDgaO2XlJmtsLu6nd9J1fK6ZamHSuuO5vgUVrX08eul7u9NfgrrFsp
	 Wzurd3yb6qLBhPtuYDJs2pZCM/0qxmtA3x+FNSrW3l5DrSpSMMt/rPcguPgP5ThcRI1Po
	 a16MJOOxg9rR2CWJ3KsyxbfFhphERjNJKwHJym3+h8xczzWUYuKB2mMAfNVfRve6gZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDA2606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDA2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336KUJ3395255
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr73ejt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b502255651so222367827b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=pl5XKQt/XAieNtL5nbE4CtZDu8ANw5mFPKImNd9va8evDRZpNDkminaV6tzpnb0s2p
         +o6m9XChGKv9BKscasGaDhloJ7PpDL1pOwjJuCjKJL6FevjT+ahEbLAwB047v18Htu+A
         tS1WwcIFb4A9VPJvDmzJlEWJckf5qg47fak+ZC75IAeysTZChEjngmDkzlRjJZo9aWX0
         ylDnpcP/6DumUrvGW5v4eRM7lRdX3VOPhRi1BVOxrXnibE5JHWgXVV6Q9qpt6Lq6vU7g
         lljnnhMb7rR5ReH/OhSs1+U/3vkULQS65pOAWJ9n5SezuQDL0eFdz5HzOaVYM8f/YbJ6
         RcqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=UMKz+dmezTcp/f6m0trregfwkDEHrp07S38V2PuFLnk=;
        b=DjWcOs0PbyTElZGCZZ2+mWDRhWy8QyB3npWI0pWMZt2Aj/WR/bvlPBN90+FWOPYsmp
         9s1J2N/JeO0CoKdNEBoBBE71fZ2DZQnVwo+Ew/SrJ1m/EQGHCOwynXB3S9pXalvO7DsA
         QbuGJRgdvqTtXaa3lr3AiQhWSuLzmLNi0c0Lm9zyrjs021qzW3I6a6W6DZ2+BnZa/qJl
         iaLyTatfyfLq0J0gcsIo+p7ue9h6f/y3vRaH0mIK4uK79eEhRCw+rmv84SGS3HFl8JXh
         f2ov2UYd1fKM/obdWmm3AOxsQ1G3AStkPoIb6tJQA/UPJn2e3EDR5dSfveJay88Gbgmz
         vmvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=UAcuUsQJ3kfAACphVehxrHIeufitprAQRG1nQhGV5blhy1AXXmnZTgXqDpMvGM2zlD
         ZMqMcnO4fGb3rUTIweBhcbExXd142/+1IQK9tVsXUkVDLDVkcaowXLOPoKzqOY3YxhIg
         0/1oA7/JcqdQGpUsYioM7pOjERElh7Ojps6wl5q0U0E5t8LXiwuFZOSH0xKdMcNcg3hz
         OZtZxahRGpnOr3pu3Z+W037MCBr0+3LvfSSnG4LUGjy4COKLwldC8xdwu7/dRpf8m7As
         o7cqGUW0i2VY/2BUkFJx0YVnZvSk7ing6tQImDIZBphX5B2kMfTdoHZGfT5eaMZ7Rp/U
         ODVw==
X-Forwarded-Encrypted: i=1; AL+hErHqSaS1FEaOWZLHBc2tiGrWoQwsOsR8/B5wu61iM79b7SrYQyHvPB9X7FYkM+cwcwjv0HlaLsPzTfZHj5g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K4VD0IUrM2tfbkCHSxVpDFvCHlnT+X7WDVveWhAKHamNZfKa0
	/G3CEfDFE0AN2izI1dURl6pB49iITyk0WvoLqXzM0O/p81ZW/rZxbIPGBgWyX/fofX7XNMsIGgn
	2EjFsSiMwjbzMh/leJqAgHsGlF4e4y8tHFWgrcFFiEgKzJU2g0nAJh1Y+JhXe0USMAkEzJs7lND
	YwfgigPGnU1nExGCylv/PayiPSGOExLqcgztoUMsD6FQ==
X-Gm-Gg: AZFdTZes0wxSmm+cxfPkbtiBagCcsgloG0RH+cZolE7sRMRnDXoHqKr/ctzhyzNbGvg
	3POgfZ2cTEXbPLtGFJWLHSJFVrLdBZKKP9iyeRjaNKxgaYsOB7nK4FPVb2IcLtaTEOMgRGWHjny
	YmFGeGw9DXYl3ST2TcIg/jpl6GpKV+uYUmPt934D/pxRjFQcuiGhMhwWdpyQ==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062462d50.156.1796280267013;
        Wed, 02 Dec 2026 22:44:27 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXw3qbcoQkjmmp
 oAm9h81yzQYbGqqNICx2sED1ZLY97s2UZ8EHvaIKdDUAsqGUNkfQjsqcYhJMu3MVLoVUP0pQKvV
 E5pMQaX+Zy3lKfdi1N/GgAPt5wruMvM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX7gkrR/31dvtt
 agfS6NggUQ3DCveBN3NQRFJX+AM3nwDgCWt8siGMDMabKJmJqP9SpiIAvOwktjCzQL4GaOfjyH1
 k3SLdwOxhkhBShCRYwTjp7N4gk7gw3/uhDk9ARu8S2pknAeXBniV+1syDAvjN9P144dSMPc0OfF
 z0w3F1ZzemKxTSSPdEUiQnxm4MCI/ElTEiPFK4HbT7wqJuLhhT7rG0hAhOGBzfQ6YTRhRJAKNAG
 C/eqmSkAWO5IZ2Zqb7VQkF2/UqGxTytiaKNss0iCB7DS8P7UbXkTz9HK0TnBjgc5g5KOOE2jveT
 iZIVb3MGoSDrlrdifRwbGkX5IMtPrh6inMJVU74C3m7c2ZdOdApO6MyiFGlZD/34Z4IaUSdOW7O
 l2aYqVLZo5ktXl38Faob9lQpURIx71+rwdRaTkNDBwoPAIvc/dkbq+QIekH5D5QgWAjwyNPA+jV
 g662RMUWmWWQB8VH4wQ==
X-Proofpoint-ORIG-GUID: eTGJQizUUEA3BqDmkxq8tc2sh-V3WkBE
X-Proofpoint-GUID: eTGJQizUUEA3BqDmkxq8tc2sh-V3WkBE
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
