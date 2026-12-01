Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155056;
	b=fRqxyieqsy7yBXk8H8KzJ+WdCOBYKXlWcwPfIzicmLkQQO3BPBWMfFFmC716++VoXJMo
	 4mGat7cedX7v1jY6MHLmZR7uXDIJ43G2ynouTBDkQpdY/+wz4G7ICiO8WyWxGamRp1Hlb
	 vAnpk5w4i+fq6J/3n+p9bmubMVB8SumROXGRy8GYaLFfOk8OeRwQO4u6RhuB1XQHUPmIP
	 nrNKgw58cGRfzhmK74UkB39OxjcKilH6LjLxuDJGrboCzahWo9z8yIJBDBsS1TiWLaBuR
	 /sokJBn4iv3KN3jCDP9cwAQSANqsnBz3xF+6QmmnGg8dlZF/wofSmhLxUhJv2YbwtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=;
	b=SBORZktF2eR9xQCTgI1EvBLe4ThVKyNX7CSuVEqXEHRgfN4YLyfM99HPXmQVTbMFvbZM
	 diX/rXD8o9jdch/4/I+JHf6l4xK9ulA1KGAIqv5W0rhHO9m+f7IVyVafTgc7exDxUsH61
	 v7HzIC5qiNauMjsG1etQppJ3DqB4uEZKpAPO4avBKlumpzAxvZ/z7Mlal/hglHjK15pjv
	 iG+d2LQt4/HV4fmwLMSZZK2YFTelNWN93vL0qnif9f+HxZQaUT1rv5R+3Qgh+Q+vUzcDs
	 VOO4Mj303O5kKPqMF1HrNrzLMZ+7MEw4IL++yvKA99TCH6qlnQYWFEZXA7I0Sko2GTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ3ZtLIx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MPDR/ILG";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CB7606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ3ZtLIx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPDR/ILG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jcjpq2727213
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 19:57:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=; b=cQ3ZtLIxOG+mWqUi
	nYRAIi92bUMyAbUrgbizjPBQ6VGgY4NbohkSlKI3dNi3O0os/N9V0kjYER258eZg
	sahr3ccYNjlxcw791dX64MMH+Mwim51t36071b73Uw7hql3kIGizHxawjdR4XcIU
	tcOfeHphZ5KCSlHMgHUOYwgfWMLObQvFVeykJZOyos2npxcfcxcH63yESNI7U20z
	v+2X+YEeuEUTGkYq9+MCLk7HiLKuLZLfO/7G8xCCqge2hqiBsF746Hlb/NsonCmi
	uktix7VvP9By3xMQG9MxJhZzGJUxMTW2wWzt/VNZ825he6bONKzTMcig4m4VksxZ
	NPmckg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k08220-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:57:34 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14159232eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155054; x=1796759854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=;
        b=MPDR/ILGTTNgyvaDaSoeVGs0GLlVSQ0qlo4uBI87i01SySpeDosJK5rI/tY6yN6wFy
         QCdhKAxYrdalFNwvB0wtXdoxsiZUjUVxzX1Z//I7GeVqjNUoWWlshMX5zHhKnPAz7vMe
         QjWUtesNJUiOgbRWM/xzlS35D1ERj6+AmWdWG9sCNA6Sw6JzvWQbaTtfWI4X6hmRY4+R
         hyKfqPJnvjPXsDKmPQEPmW8AEUlP3qaNUIPoUA2OiRWngqcrYe1ygdSsTWQo5w2XkPAe
         ug/+nmTgGJIIzPVcFRs0TMnZyah24ZkpVsRjF3R2mybNMVCk5Z//strIjwVOV9TiUtqN
         jo8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155054; x=1796759854;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEWbJtSnDQGTzJpRRbA3scTXW8Ad1yIr1/1nylUyWl4=;
        b=P8nL6uThr0UvhgwzGjDsqZNHZx3xpg9DAfHViGqLWWfqpBxEOld0prRPcUnSU6BvDX
         sM4w3P7Cifel0dI1dvNzd32PYFZWBMOAyfQskS238tu1lsqO2KU7hl9D5lZdNQqLKunv
         J7G8eh+16sF7knIRdfcakxpj3d0y5NxIKmgh3DtlrRYasPQLkgvrv5M8z95npxHkEMog
         rIq/oRZgBmDH8mjqpczNFpllzlQ6aSsmN86V4fXvPFsMImh3HSvsYBk/FoyIDgKsdpvY
         8XRMJzAL6f/37nVU2MBtXayNirwTvbhpoPYC1cutEQrmvESLI93EOOebGg/2qcUABP3B
         6ueQ==
X-Gm-Message-State: APuU4Z85lvUE5ONs5GwhpOkySz2fHXTieD5HbLOkGJPDtx5wcrWemCHS
	JDLqGkmu+qW+TQzbLhxJoqb2HZqscEp/ifPAqi4tdP6hp4am+EIVvt4BjP2Qi6+6rUB0Z2c/vby
	ts6dc6l7kgVLm3Y/2GWuPjp+5f26rkcfkA3CWxS1MPfR3mb8H9zwfx7rU7+D+WF3atbA=
X-Gm-Gg: AZFdTZcLgMUdp2LxWoRQVpUYQgPlqZh206ISfLmCLEaZeq1sNnbLVipDB3dOqwm+yyz
	Bpu1fJwRKHO5h1sh2BdpYjiwLFExWUp6fxozOM1ToTwyjyHkJwlRIFUGRxHNVdtAydtEJXTRB37
	NOHkRlEURCdPxA+xobsJOrg+6S3qcwJNF9s8/nektuEkGduoxO72tgkzxvCkYAyByKyign+F9Vd
	Fa6loS0OT6lE7wkHFZSiTebFTfqCQDE2wYFu8YMtwuok06IruAsPECfahagf4cGqzNlLiSoAzsW
	iMcfaNCEtuVkD+4LY9IVr+78luTM0nQL9Ik/ttqnNLQ8esLbUOLo9RUggHyXEU1CDexiPQeU6hr
	1WSXDQRgm3u5M/WvGa9I8FBYOIGoIb97WzGeIYL2y/6QNRa4RoEK0L7RNqnUT4M9pZlR4HrNtfb
	rtzj1eenovlxeJSp75LCNip7N7QPI=
X-Received: by 2002:a05:693c:895b:10b0:385:cf42:9b98 with SMTP id 5a478bee46e88-385cf429dcfmr37060511eec.34.1796155053608;
        Tue, 01 Dec 2026 11:57:33 -0800 (PST)
X-Received: by 2002:a05:693c:895b:10b0:385:cf42:9b98 with SMTP id 5a478bee46e88-385cf429dcfmr37060486eec.34.1796155053035;
        Tue, 01 Dec 2026 11:57:33 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm37648295eec.27.2026.12.01.11.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:57:32 -0800 (PST)
Date: Tue, 1 Dec 2026 11:57:26 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Suzuki Poulose <suzuki.poulose@arm.com>,
        Steven
 Price <steven.price@arm.com>,
        Sami Mujawar <sami.mujawar@arm.com>,
        "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>,
        Jiri Pirko <jiri@resnulli.us>, GONG
 Ruiqi <gongruiqi1@huawei.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Mark Brown
 <broonie@kernel.org>
Subject: Re: [PATCH RFC v2 5/6] attestation: providers: introduce FIRME
 attestation provider
Message-ID: <20261201115726.00004cd6@oss.qualcomm.com>
In-Reply-To: <20261127-firme_interface-v2-5-ab88b2d0b4e0@arm.com>
References: <20261127-firme_interface-v2-0-ab88b2d0b4e0@arm.com>
	<20261127-firme_interface-v2-5-ab88b2d0b4e0@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXyOX2cOuag69N
 Zhh1OzJ03+gdZntKbwqc0pQXoqX73KTNx4AM5UGA6/oq4z3GXoqXOslXzFe6tq9mymAx497XLQu
 8O6DH1EgyU8TUoKf2AEgEHnp6Km79OiRfpdnn+B2XL9vvhGXX4N1lNsbs5xZiRVVycjfCCX63ew
 K3Wl92+J8ZZp8XAMiEagS4sQQjVToTkf4/wG7IZ8pNMKaHEbPhNBhzud7QrtNUZQzK2/A2Ii1Ih
 /gXZMvgDZ8T8nUDGcOXdnrzmvrbKVC71IGTgLv5XGXxqHvBUgLP2whhLQCcXg9ygtJJJTaVDcjc
 Xy0bE9PVpkSm1flXfgzwNwLRgcrNdUuCYKrP9qAFEv9NaiM7CyRuZU1j69K1g6aO7aXl78GHAJx
 DLcC9eJsFSTplDYDF5kuP/gWXKWZlbzlYdsnDMS+m0VUu1wIAE5S2mnqihwij8TmGwqFRgG8I3u
 oyf1Sxy4xzeAVm27DPg==
X-Proofpoint-GUID: YoGuiXpjv2u8PYj1x2cH3Qr81j3fhak8
X-Proofpoint-ORIG-GUID: YoGuiXpjv2u8PYj1x2cH3Qr81j3fhak8
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f26ae cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=uStyBHIpbHNL_9ELBwMA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX68PabhU4qiDC
 RgmvOYI++tJH+eXXtfjynki16XyM7FW6By3Eu6aFAsH0mJtlrqQ9mCCLuIKZDmxS8g8qSjFj0x6
 63r3tIivujHeXPKsfyNHSO+UO6EYBxs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

On Fri, 27 Nov 2026 15:28:35 +0000
Yeoreum Yun <yeoreum.yun@arm.com> wrote:

> Introduce FIRME attestation provider for retrieving an attestation
> token for host.
> 
> When a evidence-get is requested, firme attestation provider invokes
> the appropriate FIRME interfaces to query an attestation token.
> 
> The steps to retrieve an attestation token are as follows:
> 

?

Seems like some editing went a bit far here!

> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

A few really minor things inline.  Very much a drive by review.
I'll try and find time for a proper look at somepoint but don't wait for it!

J
> diff --git a/drivers/attestation/providers/firme.c b/drivers/attestation/providers/firme.c
> new file mode 100644
> index 0000000000000..b8de3e14aff5a
> --- /dev/null
> +++ b/drivers/attestation/providers/firme.c

> +
> +static int
> +firme_attestation_evidence_get(struct attestation_dev *att,
> +			       const struct attestation_evidence_request *request,
> +			       struct attestation_evidence_result *result)
> +{
> +	const struct attestation_evidence_object_request *object;
> +	struct attestation_evidence_object_result *produced;
> +	struct firme_attestation *firme_att = to_firme_attestation(att);
> +	void *token;
> +	size_t token_size;
> +	int ret;
> +
> +	if (request->objects_count != 1)
> +		return -EOPNOTSUPP;
> +
> +	object = &request->objects[0];
> +	produced = &result->objects[0];
> +
> +	token_size = object->supported_object->max_length;
> +	token = kvmalloc(token_size, GFP_KERNEL);
> +	if (!token)
> +		return -ENOMEM;
> +	if (object->supported_object == &firme_attestation_evidence_objects[0]) {
> +		ret = firme_get_platform_attestion_token(firme_att,
> +							 request->challenge,
> +							 request->challenge_length,
> +							 token, &token_size);
> +		if (!ret) {
> +			produced->format.vendor = true;
> +			produced->format.value = CTLV_ATTESTATION_FIRME_EVIDENCE_VENDOR_FORMAT_PLATFORM_ATTESTATION_TOKEN;
> +		}
> +	} else {
> +		ret = -EOPNOTSUPP;
> +	}
> +
> +	if (!ret)
> +		ret = attestation_evidence_write(object, token, token_size);
> +	if (!ret)
> +		produced->length = token_size;
> +	kvfree(token);

Consider using __free(kvfree) above and that allowing you to do returns on
error rather that that hard to follow if (!ret) approach.


> +
> +	return ret;
> +}

> +static int firme_attest_drv_probe(struct arm_smccc_device *sdev)
> +{
> +	int ret;
> +	u32 version;
> +	unsigned long feature;
> +	struct firme_shared_buf_info shbuf_info;
> +	u8 max_pat_pgcnt;
> +	size_t max_pat_size;
> +	struct firme_attestation *firme_att;
> +
> +	ret = firme_get_shared_buffer_info(&shbuf_info);
> +	if (ret)
> +		return ret;
> +
> +	ret = firme_get_version(FIRME_ATTEST_SERVICE_ID, &version);
> +	if (ret)
> +		return ret;
> +
> +	ret = firme_get_feature(FIRME_ATTEST_SERVICE_ID, 0x01, &feature);
> +	if (ret)
> +		return ret;
> +
> +	max_pat_pgcnt = FIELD_GET(FIRME_ATTEST_FEAT1_MAX_PAT_PG_CNT_MASK, feature);
> +	max_pat_size = (max_pat_pgcnt + 1) * shbuf_info.min_size;
> +	firme_attestation_evidence_objects[0].max_length = max_pat_size;
> +
> +	pr_info("FIRME attest service version %d.%d\n",
> +		FIRME_MAJOR_VERSION(version),
> +		FIRME_MINOR_VERSION(version));
> +	pr_info("Maximum PAT size: 0x%lx\n", max_pat_size);

Can this not all be obtained from the cltv interface?  Feels very noisy
given more likely to be useful at runtime than in the kernel log.

> +
> +	firme_att = attestation_alloc(&sdev->dev,
> +				      &firme_attestation_provider,
> +				      &ctlv_attestation_firme_family,
> +				      struct firme_attestation, att);
> +	if (IS_ERR(firme_att))
> +		return PTR_ERR(firme_att);
> +
> +	firme_att->version = version;
> +	firme_att->max_pat_size = max_pat_size;
> +
> +	ret = attestation_register(&firme_att->att);
> +	if (ret) {
> +		attestation_put(&firme_att->att);
> +		return ret;
> +	}
> +
> +	dev_set_drvdata(&sdev->dev, firme_att);
> +
> +	pr_info("FIRME attestation ctlvdev is registered\n");

That's noisy for something we should be able to trivially establish
given there will be a ctlvdev.  dbg level at most.

> +
> +	return 0;
> +}
> +
> +static void firme_attest_drv_remove(struct arm_smccc_device *sdev)
> +{
> +	struct firme_attestation *firme_att = dev_get_drvdata(&sdev->dev);
> +
> +	if (!firme_att)
> +		return;
> +
> +	attestation_unregister(&firme_att->att);
> +	attestation_put(&firme_att->att);
> +	dev_set_drvdata(&sdev->dev, NULL);
> +}
> +
> +static const struct arm_smccc_device_id firme_attest_id_table[] = {
> +	{ .func_id = FIRME_SERVICE_VERSION, },
> +	{ },

Trivial but no reason for that trailing comma. By definition nothing
ever comes after that.

> +};
> +MODULE_DEVICE_TABLE(arm_smccc, firme_attest_id_table);
> +
> +static struct arm_smccc_driver firme_attest_drv = {
> +	.name = KBUILD_MODNAME,
> +	.probe = firme_attest_drv_probe,
> +	.remove = firme_attest_drv_remove,
> +	.match = firme_attest_drv_match,
> +	.id_table = firme_attest_id_table,
> +};
> +module_arm_smccc_driver(firme_attest_drv);
> +
> +MODULE_DESCRIPTION("FIRME attestation provider");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("ATTESTATION");
> +MODULE_IMPORT_NS("CTLV");
> +MODULE_IMPORT_NS("FIRME");
> 

