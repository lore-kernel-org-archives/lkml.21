Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497517;
	b=GH2NU2nE3IE+ERQNJJfoWz/xfAOrun9ezhAk0snW9pBFrrd39CnhkNw7bsufrfFxh7LD
	 tx9bm2e81qxHnYuT8AZbNXB6pXLCjfvGwgz88JKhNj4g+vriAQf2V0eJUWe23qdAfLSGX
	 gWZBqqdic9W0ye5u9FTaiOWQ2hEI//Pt0+Zfd1rvNL0TNeTug+ekXcT/b1XMGSxqJnixp
	 KilEV6ncb54V1jQzkHXD9GRXK97DwGrH+1wH+aspvgjM6r5bJPLw/UVuMwo1t6Ut9Kqqu
	 oNHKKDqYUS6wH/Qmb7eL9rLy9ZKL8odE93wuo1S7zl3uau37S8TFzpDsK/zE5/teX+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
	b=oXT2ooa8XX9vUAq9qnONMsLrgic9WAzq7gqMh8mEMgL7iyeLjmYTmBA6wC6A2RBa2jlp
	 YqzTMnXWy5oD85POD8692IGS1Q/cK2AW9kMFZpil8tOHs/XIQJv0fP+bowtE4S+cMq6F5
	 g1hkFQmmjKJq3ZaleL+MiQ9X28f5doCCMvNsa19/S05pb8rsZBqEL6Q6nDBIImVo6AwYT
	 YqioU/ZzUb1llg9xXEPALPP/3hYNQUCUBsE7R8lWSp54SdgrRJKqlOApzBAX181Qv1dzD
	 zdLvLlLtJBO0i+E5CN5SOAQb4wLlHH85PTvH/WqTXPfIEVp8uPxU9RrkU2O6VMuSvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF4E606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FF4E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lhpuIs3y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4Jlod+Y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bkKr2773881
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=; b=lhpuIs3yEDtq8zVU
	HbfU65OoQC6WjSTaM/W/Wfbqh9+3rXwCkJAZFnsDBBa4rgE/JysaBnaLurjjYluE
	yoMzJ5z3udHDONpx0tDMrSMUXO0hwfso0TMl8emKrK7OfFK6cdHfLOrzyAWm3UB4
	vRjQ2kRtTq3nYEE7CPrlEBRIJQk8aD+IzsmH1yp5Q2trpSM235nGGME/e3xpLin9
	8uWfClU9i+Su4T6dpnoPeiP4pfFc89PoRAFWhjfAs8x3T0rk5xlgIuwrvmI60S1X
	UORguzwsqC0I6g2O6pqhb2nAYleCZMBptCRwZZBRRva6A6bwMV/Jp+EExnIY3dAF
	cUVGlA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygchh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:51:55 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so496794a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497515; x=1798102315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=N4Jlod+Y3MkUcj3zpBnRG8zyZioAH9NGx7ZAxHGmP8Qmsk/w5bTdTxUjk+NAE2lsMS
         C2c05X6mpP7t5ov7xla0MJhX6hf5Z4xtWZngpT3RgvWs9kISJEMHkDPQDb6773wdw58b
         WL9g2L1C6Skj+bvVkB9rrG2/fSaxYFmOldjC0o//qVyS2q9b37NlYmdWoWJ0GSziZhv3
         iFpt66ul2FTO7asuwBIW7Ef3gyvO0/WUjVSt3M6hM4vvuMl/C2wXtDOXwftfatn9ALO9
         Q5J2ESNNrfbJyeA+62vgIPw08/00uGIA+PvRvzYV4Z2uZU+0ba+RhCrkYH4a3vu8DOm/
         R59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497515; x=1798102315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MU0mg9eulO3LIpArCENGqFytp9P2vN7fwXXr4xnCfY4=;
        b=ToX3uc1qPzwjT+QD1g7QL2TidLt1TzUGZq0JiSHeRSOH1WCnu8gHPlNKixeQvUWDGH
         EMcwu8UEtrkij0KYRYN8sQbXL231wwHy5chO1bfOELj+Iub1y00MxiFChL5D5dKsWg9i
         os8ijqz8sDvElGK2lMBooU5ZtFk2xsFRgoTp5m23T7jAGz5uagXqCw86/iXiBDZElZnT
         wb13ZB9pDAOCoevTSRyNbCKgc0cokjGBUQYi6v3q1H5nJpQ/n28qtpZ3fuRaCr/ljlAs
         re2/zra4WZA46yN5xy2mMudHvlwWLmAwjA5H2JAx2gIkaVw/+CNEUfRq8C3vDEafxwTA
         vSYw==
X-Forwarded-Encrypted: i=1; AL+hErGniwDvGaOZy0thfAsck1Nkk38yvmcgSI003qWB7ueZGoWewFDpdGBvKMDWWlv972Sfq1Y/vANjoNRYF3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIUqcyu6tqLtgnYNvdnOC8uwBL9SDj95QdPCknHSO2LeMGjy1K
	7sKyeMsVgDm1P4AxTrPVszpfg0gfHeMKsa/s4i6mBV0WVmiH9qP9AtILFl0qwkZDVPxYUh9dWwm
	dE8PvvA6yqCpdS2FJQBe09j6MMKkx9HYeXuxk86CMEPH4KBVFNDwIpNLqJf9m4/lv/QM=
X-Gm-Gg: AZFdTZd8KWKOsKVD22wI5ohIskoUfzKJXh1uQqSsIkHZEqrNk+mTT1/ZmBalPcbG3gr
	E/HCEVdZWUnJm8s4H60cNoUYrTT/RfxnejNsnqVMbFYO4/bbn1YRd2DrmN6k6PDaFPRa6JLfdEo
	i9b6CMRp90975kjI4I8KcC5aNAwRZZek5k79cIU+ow2o83wMijdbR8bpKfZ9J+NJNAaC+EqWMlp
	6Cg+3eZBMcQZ9bBWWD55niMvnfFlxEZ5TUSxacqtM2Gnj+KBdDVUjpRJz2Ou+EddfquRB2bw9ZY
	zXYJbF9qyP3+w0koUTkPiusNZPh4gtPcGMYgGVA3fcFHMe6Wy1G9SgRVgmbyE3LsqIgoOQCaQLW
	SLoyzG8XQkvD3VDmrJh/KgtjATYwohr9PX/Z54yxeixUX3BmzKaRhkQtKyfuQj+tYxMs8p+IWS0
	6PN1PJX0UZQZE3jiY2KQ==
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738922a91.38.1797497514556;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
X-Received: by 2002:a17:90b:4a8f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b970265ef8mr738908a91.38.1797497514012;
        Thu, 17 Dec 2026 00:51:54 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm7854998b3a.6.2026.12.17.00.51.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:51:53 -0800 (PST)
Message-ID: <7894943c-597a-4f9a-bac5-79a8893d0b70@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:21:48 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 1/2] PCI: of: Correct pci_set_of_node() return
 value documentation
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-1-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23a2ab cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=zv_5qE797hUBxoToDSIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX3sdMitKUDUmj
 XJvtNg/TfU8ExBPdrEKiwSoQv7xIz7XFxIsqzLBMSZc8Nxdp9UpKTEZNDwaVYGoqF5r77VH3aP3
 1P4pTXYmXgFM/zEd2aJuRXogQ1b81KA=
X-Proofpoint-ORIG-GUID: gGDXNu5B3cRBBrjRnfukLZryZH-95mpp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXyGiVJHPtxmfx
 X0xZzDJ1pVt6w2lGDdoVYfTBCXHB4O1OLchh46qQxEsISouttJ8yc9ScGHGgIwGGeukZ7i1RaRG
 GO1UlGjm0lL6++cdUnaOuGvLzHEkcPhWFrXbjNVsxiKan/n60ilK5QvNYWyTtU/npydgO4uWTaj
 dLj+ADj6fwhdv41z0ybvkFIcv7SraFhKoSfRGlZL3rEijrN6yb5PCaRwGw8PgkdKe5n1mfDFIBP
 9H2a74uwaKRs+Ra1Vpqj90SPs+Cp2nf5CnXGyng32jDO1h5cBMe4LB7hUNxtdg8jD8ZRnl22ytG
 oRuYz2QZyPqH2YvRjdu4WqNG3dh/Vx4jOzeKV7L2Vown+czOdiC5kLWQrXdijgf3bqWQLSi/o+5
 xGub03Vrkg5CV7PBzswpMot1xRVVZR0/7pjeSd29FhwocHuienBNyoDIOIAIX0r0O7D285MABN5
 tCY13piw22jrq484ebw==
X-Proofpoint-GUID: gGDXNu5B3cRBBrjRnfukLZryZH-95mpp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") removed the availability check from pci_set_of_node().
> The function now returns 0 even when the device is disabled in the device
> tree, but its kernel-doc still says that it can return -ENODEV.
>
> Remove the stale -ENODEV description and use the kernel-doc Return:
> heading for the return value.
>
> Signed-off-by: Xilin Wu <sophon@radxa.com>

Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.

> ---
>  drivers/pci/of.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index a51dff91b196..9e82c79be3d8 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -24,8 +24,8 @@
>   * pci_set_of_node - Find and set device's DT device_node
>   * @dev: the PCI device structure to fill
>   *
> - * Returns 0 on success with of_node set or when no device is described in the
> - * DT. Returns -ENODEV if the device is present, but disabled in the DT.
> + * Return: 0 on success with of_node set or when no device is described in the
> + * DT.
>   */
>  int pci_set_of_node(struct pci_dev *dev)
>  {
>

