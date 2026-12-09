Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808744;
	b=u5TLqGfSvBVajIXF12zz5lhCOCUICLYrI4fm6DPSvkD/jM16sAAy/k/d/HXyfWjI8WOM
	 jII/DZeKc8acw1brg+y3WHZyQqz/gFMxMEEzZxUNks87lKDJhQ2aqb6UWjxeYKUjJxC1o
	 x+BZo/Rw+TZky5MpCIuYT/4R8gtZAXorC2FrRgkJjLQjHHueZNsjO1SCco8133sN8ihJB
	 5RHnF8XJZEQKmOAlpk1Q9YDdirCr8T1yJS49y9+Zdg8sX/ZAc0dlq9/OT6KcAP0iNK/Cl
	 KqJ6mSX2gJGdtAh9MS3taYXn+kzid3JmPGA1nl5Qxje67lxwi9+Lv9O6m8C0fGgNPmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
	b=yOr/67ROv2H9A/9fHtoZKMvlro67cv+POVnk9sPWEPy4ZVE5otC7k1d/cGgauUYQGEEj
	 R1nLRkCzy+QgILI4Y4ED4dngZi/aPvvx60HU8hNGzcUH8A8qRV5PJrBO0WA2zw0pWisHX
	 qffpVC2aH4EClEc5AWtMXNIZxo/vGbr/vFhWpRRFcYsrZAuGvqzThdwMAIVgRepbixZL1
	 4Rts8r7MLU2k0B66/c6jct+HkrpxkMBHH9kiTPCjn1dWmFFieIEDjtCjiAAWB0fFGmUNf
	 qWXJrbz/02lhOVHoKM/D6/o2uU05KwLUXN0LDY2isfEoNQA5ou7hvXUuvqPjsCHFVTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kexDOGpy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdMJLNw1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4235606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4235606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kexDOGpy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdMJLNw1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aIND568883
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:32:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=; b=kexDOGpyY7/fW6c3
	VcqZLP3Ah/x7cRIRHcGOYskloWNDRn6rnYHzzNriKLBAd9NUVdhkVU8mdXvo3OFt
	Nh4MQ0yCwsQzPfwiVvlhW3/gMz1eIr/H8kreFGVoPq45e4KjuU9i3LWY5Q5BFJAU
	WYkLRdN+Gb09wiWkHdDBayZ8JmNTfYZwg7xYoz5OT1xReju9KMFtM2Z9Ku9+95Y6
	A4drLDjwI//W393twN8L6STpZG+nGgbdxSvN0HPU1TtPc+Jl83dBd2uT4ZVRlmyD
	8bP9TmHKOmdMfJ/0lsZxp5C7jn/7xlh69wTXoMGaMYWfJGIt7fbWP9mbcMTCUcfw
	QwEoZg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2p99-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:32:22 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so1610621cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808742; x=1797413542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=TdMJLNw1IfKzuX7K12MWrLBy/CWrWe9N2yH4zCA4ef/ugzPTJpy1kmvkgXkoljffOS
         OBBAI4v4Q6B7j243mWuTy1mJ5EM2vDSlFsOtVdKtQ457necN2qF/2MuV87piDBquvFjw
         JiDq/UzyxGLzcaUhof20IxaMbdk0yolVaPFG0oZ1EviZnp2k0vLdti/DaMbNyFqMbVaK
         Mnx5ttjqp9n4ZdTLvkZmTOAgPmBkCGZJTQ/zIPJO1PyXPpI8A690wrBjHUFETSjjSyAD
         3HsbhOdp9ER+Y3CN9EOJHH8mQP5mjER+tSzj03dybV97PwBYufNpFm8LDxQGUGEEavAU
         cCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808742; x=1797413542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M0dsbSDtUAVEa7Ftohe3ontNMYW/K9Cztee1iVbWy9o=;
        b=kXpv5Yi3k3S7zVk2sC+h2Kq7D+rweOtOtdhmyyvvHcPplwBPTanUDKEN1k2oWU4opZ
         TM9GHQXj+D2yr26ScNR9yCajRHJOjP/TIAhmRrL96c1KZKkAaw5x35g+aRJzrYdK5JPl
         bv5gNdvaMyG8PE2vBTjBxyZ5eP0BwopJdk8R4P93/IGT+dGrnEBFyUN/owtgPvXgaiF8
         a3FFCbcbxNNBJLmInx3IwpknRf2bct/uXq5JxBFZ2ZR87enqIacFee28jjJAcrWqZLf9
         3Dm+8i/aO+HsQh87jExIwln/RJ8g1Pc8ynmM9hIGxgEGS+XDMtmVaxrucS+cgLqpi8B7
         1EhQ==
X-Forwarded-Encrypted: i=1; AL+hErFxTJTdhffjB5LTlefLIJFNotVRsZ+ECBf6C21AkdLvXyk1GKajd0S1ezg+6otdUiqmkQihSSoSz+bOmJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D9eyUkjBKhcxtHPIfbUodkHlG6Ns6xgBfdxGEdLRmKy1MQ/CV
	T5lg3aJtD8KkHTKkz/e2C/BmbLKT8dFANQ6M7bWefhFd41/TY4DlBDNpLiAjsVuKdDBZnN+tIes
	gZbzr1bEZM0CeHzHtmQkMtRexqqmvc6uK1247NMY8uYqc/uHuchEsxfO4kOlsUXjYn9w=
X-Gm-Gg: AZFdTZdWCcQ5ixGNDJRUsJYQz1w/TO1i8JjF4lRYgPGJAEI0kIxOKyeG9X6x72B7CLo
	QuIj8CtBE43to1NrBIIvLh5CHhz+hpYDNAR3pUit5WBYNze9NrxxRLkYaInbLNCjODYEtHMr03R
	sjWl5KZ4e5wK5Qy4rEN/fAy63ij4BXzDGv9lkxBE7nU2qvdwmPYVl97pZwRoWe+eKE3nu0LAvRh
	f0N6lWrfN2C3LgOx5jrFHunU+oAJ1i1PC2t/vZx7LcDxQaGrzCXqao0r9ARWen3stOobzdHysAc
	APkWux4bvPZPLqZj925immZOOH9QOAiGmc/+tsPUOwOZBIu4JEk+QVQIgvFezXHrYEhgS+FAlAb
	B1Cz/ttgrn9VLNkomIoHxGPBOR38gY4KlWCn/yKpiah+xDx7/PbwEDAr6JV/hExpD9knw4g==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513661cf.5.1796808741885;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr24513431cf.5.1796808741327;
        Wed, 09 Dec 2026 01:32:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm63387766b.3.2026.12.09.01.32.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:32:20 -0800 (PST)
Message-ID: <3fc9df5f-4d07-4164-bbf0-130ce702f741@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:32:18 +0100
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
Subject: Re: [PATCH v4 08/14] thunderbolt: Decouple ICM probe from NHI core
 via .select_cm hook
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205083342.4009278-9-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX0UBVPRNdiAac
 t9pQZW4Jb5VyYTo0bON3wz6uxR9DbL83n1Lbmwk5wxSlyXlU47Jd2AE5NEgqGz/9PP1TjWQdV8a
 E9WzIbIRY+4ezRQI2PBL3IpavhlI1WLIJnW1ADrCS2Z/Ybf73ymqCOyqVz1n7pN8n2AKVbiczx1
 ATrHVoRCQQHCBPKcRUFXXGE4CEsJN1l3gM8zWGxlMW7AkMZGThUGIYT3BPXYKIPzips2lrdqGfs
 sGJ34q8+DDJV35r4fnGR/SX2eXFN1eQzA49c1eCOxvNdR5Ob2NCvSayyUi7Q4h5Ylg4Ni93uCOh
 OHIhkgSMwvnqQvSDmF8QfNbj9nwKfER5rzUKs0549SA3AcdQanVX0rpSElmO3fjwQ7n81nUMbv+
 NjlfWxHrA9/3Iot1sdtOiET1TBCJIGrVbmYxT89Tn0K235ma6IIm90T0F2FkBTwxkqM9or0G6fw
 ZQcWjsiqbAVp4sP65XQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX/yEll4BjoCwQ
 gTUF4ST1y+8e9HKEp7+yb9FQBImhtk653LYZqAlW0yFPtH38qr5xA7q7/FS74FSKtJWOhxm2Kv9
 I/yLWayLWV/yvTH+Lx0SER6SOVWqmPo=
X-Proofpoint-GUID: BagDATVPDD9zCK1xcDeSWHS9BSk0oyvm
X-Proofpoint-ORIG-GUID: BagDATVPDD9zCK1xcDeSWHS9BSk0oyvm
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b192026 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=mpaa-ttXAAAA:8 a=HsnXUB6LjxI_zG1muzUA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090034

On 12/5/26 9:33 AM, Chunfeng Yun wrote:
> Currently, nhi_select_cm() in nhi.c directly invokes icm_probe() when
> operating in non-native ACPI mode. This tightly couples the generic NHI
> core with the Intel Connection Manager (ICM), which is specific to PCIe
> controllers.
> 
> To allow the NHI core to support non-PCIe platform devices (which only
> use software CM) and to cleanly decouple ICM from the core framework,
> introduce an optional .select_cm() callback to struct tb_nhi_ops.
> 
> Move the icm_probe() call into pci.c as nhi_pci_select_cm(). Non-PCIe
> drivers can omit this hook to automatically use the standard software
> connection manager.
> 
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>

This tag chain doesn't make sense as-is, either take authorship and
drop my tag, or keep authorship and the sign-off. This is a
borderline mechanical change so I don't mind either way

in any case

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
