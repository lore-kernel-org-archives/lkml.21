Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033067;
	b=l0RGPH5m0aQdHXsoJLzOdgJ+/fLyOOdtIp+x9aIMf9y0J8wLAqlahDk2cp4SqxTlvNLC
	 3/jr+kfarFak3uueqwctLh+RNNFqedwQkgGm/44uOgKDfLDbzO5sEA5QN9uOJV7E62iiw
	 QKiNQo5/4F84IA1hRyj4sOgnt7damgFPRecaOo/pNCgxYjNct9YX3pbyR4UDdFO/mGQk/
	 45m7UERDy30LQ9/XhfIpUoqMaj8TkIk4826JYvS29LNVNBAGxiuQtRev22WlqZeNGFqdn
	 G/Qvv2D/oA0y5E9y8N3kAOznpeIqzyfMK3w30nNJXBkf9RELhVJxVkhxelXbiq3ohlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
	b=5liWNfOfwfR0fD7CSH6/2/nHdwiAG/Uwgku1TIjJJUCfhb6YPhEdf7uTFb8WzIU6JyZy
	 p1g4oZZ6dJ1mGQCmCGrqX76GBYb4bzT9YbjQ/8mIhOX3vu7eJTIEvAipdE+blLpgYEbPN
	 ULhftKH0bJpixQoaboyUX0Xcm4b2b9fapWQIsaFh2gct8DoWbDFNhgXlD69VTCCZHnFz8
	 +8tBMw/K3NEH/PnvKKR5wHytzoDEQONx+qwouVGQK6zGh+NVFkzTKxr07z6yhzFpUgggu
	 82ek9eDARltvBnc/PhF1bzHQPW0wrRfyFHOQx3P2Qh0nXi3HVMraW6vD/DVY7iWJW+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu8SqUC1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHDuSbFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD09D606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD09D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zu8SqUC1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHDuSbFk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqbT2375734
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=; b=Zu8SqUC1yVHD7ELO
	Yl+zBYcfWavhhJXeH6fXsc1mRHd4T2526gX3OXxHpEAuy/ycQ89TsWy+1FoSFPRe
	TODTpIG7IXkg+vGG7S1dC2nc0y6ci+PjPGv1r4uAhyFoeuhnpMq668iN7Eo17TTC
	Jz42Bl6HN8bxttvQZJG1mBXDgPJkYXo2jxviYh0+gduhMkT3Del2kBrrS9qjos+c
	bQgBZkBLR5P7ZUzYEoSkYSERXodEgfrbXlD4aRglM6vTO0wnob77DlG1wxosDsHa
	m4RQEq6a70fli6ls57S0j9u9g5vccDfTm/jJUV/xMYWq9jg7nffFtFnQThLI6e0h
	a749/g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r6u1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:25 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a59717b0c0so6938289b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:04:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033064; cv=none;
        d=google.com; s=arc-20260327;
        b=qo1FaKdM5ySFsn2YbEEeXkgn62gE4p1XZPfYv56VLUqMhrzAOiLZELQvh8uKCNx/SM
         OBq+98fdmAlJbOEBJm9DrUv9AfsblRdGTnGhBW5R69vUXQq/5K2zf2t6mwcv2ztctjfI
         tepETYiYYtG4N90jpa1mpYpjwrxZ95sE4iV4nAA1Fv3XjsFOYXpCuiEijyzr3BQF6acr
         AqNUZGBptMgv6JYSe/cl8NJMx5dnTGIU5jSWdfPW9u4YuIJ0CCzr3qQStOnz+yyc/vzA
         DD21N1c+jYEBgv12Fp/YBcaDRUq2ESTA7+AEM3C4z36s/q4byA69Ca39J+XhslBWvzkx
         +Exg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        fh=1jaBBBfoniMX4pxQZDg6IJT33m/CNuz0ZhwUxo7BGeg=;
        b=Hig6Zea58loZrST0bs1UGKJnWKmnf6N6IUol/NFhEsmZylGRyyQTEvmoAV5YG5cJF6
         mEWDNUZgQ3+TxJYozSNZqSYaDF54Aiua7k/E7O3fPJamoCpEfr2/fFZvza9RdIJ4hg6x
         IaJUi9MRXKjmQj1LoqbdvCiNrrgIOZVUxhxE0a9xuikitT7pnpCp8J7RZPGAkSKGOx3o
         o4eGkcZj2aLYrWnm+OKFPAGZihwq8K5kSwagc+Kjw6l0NDHOA4kIpCPvi3FyETHrQwA3
         q7ZF9pc6UIt3ZZhMNZGjWceCV8+W/W99XTjHIh1JBievBSvJhYsTZ/0et29DHkI2RkfJ
         gaGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033064; x=1796637864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        b=ZHDuSbFkmVmIauqrsmtgzRplq3FlswQcpNZqbLYf7msnt++haXBM1VIc9tmL+kIB+0
         g4plH29sZBsC9UQYCSSEXvy+ZkgvoQN6dUtk0JFUM6uBzME3TIHjXYSRIFs6GkdnLIce
         s2LjV0v27eaQj+Ug2kHQ1Z6hCinWOUF36mKVYQUGTT8JQTFNP//318HtRIQyJHkxeHyF
         sKRb6dwo08PGNUefhZSr2wcAFPxiShZmjxkme5tiMtKIAgMPMW4NfSlFJ1XscRmHNbyn
         E+odSOAx3XTNsNVdkLSANSbPyJUnYZ61F9TNz8wl3I5bXh7C80NVXQgvVDvDoVUBtaqC
         JpfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033064; x=1796637864;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L84l6fe02HIq9HaZxcb6MHT+eG5t9FD/jMHFHRvryag=;
        b=pHTwzQB4BQ9wswWbQqysRFPzuR3+BknxT/bDMQEyB3EuW88PNEkNOXqWHwCEBSq/dn
         axbPLFh+sgUY2mm9spY60GRjOq331xzVuf9G+a1z5BAeELnjtvqOvLokCAL2H3kuohPV
         RrZsc2ePaz1ZMWdDykdqM59RIdSMUYzkTsLm+tOninuKQi7KMCBEdtZgXwpizau5yl5f
         G/hXqL8x9lBGKoWXJIQdB3HxL5CB0IViCETEORiyHj3zpja7RZfKc3WWnP5DsnU0ghIk
         Yul3zZqzSH3krMC1MIy5rFF6AHjrPgX7fplpwnsuhjU1ThNN7Az+zVDWpDU49YjVliUm
         AOsw==
X-Forwarded-Encrypted: i=1; AL+hErGyyT+XlxSlCqwDmuHqMjAyNvxzG1XSKety0TC4vyD44k1RU5aEirAYiECiwkxUMU9APAg3sIIgI0o6yWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AgApqZa1bKzF3PmcFLoqi98lzWoPEwPLVNQCtWZmvsbqh5TnW
	pMPATmJSQF54bYlyH8aiGQvdK9k3pMIkEQpHQ4ukaaJFiPcpGlA7QESQ2z+WztgR0g8m1AUk7KI
	W9gsvkE766TO/BktpC1rOw0RFcJJ80m/vsOYu8Xnys3VkgLwnMxb97zqWMLVVREUtWGltMMDTus
	CJghSAjy7S0FgCAnPsNAn55EY5HP82wiD3ekG9XmAkUw==
X-Gm-Gg: AZFdTZcEjQtNli6dEiXNaXJTnkKAedhEABj9W4lRL/HaVqiA0KHMCAf2d5a2vwnce/Q
	h/suSyJ8CenhzBBn7TcV4Qla7dXsIUIUHXBS/s74ASWaaJxJLVJM1rqmhGmEqa3SF4FwKpdVPp2
	U6PdNiEPkgyz2qtGnFmFv7EI5z6CH6PW5SmogLsr2qj/8nV/vWtgoYVGECnA==
X-Received: by 2002:a05:6a00:230a:b0:8b6:594d:702e with SMTP id d2e1a72fcca58-8c87d805b36mr33399127b3a.53.1796033064138;
        Mon, 30 Nov 2026 02:04:24 -0800 (PST)
X-Received: by 2002:a05:6a00:230a:b0:8b6:594d:702e with SMTP id
 d2e1a72fcca58-8c87d805b36mr33399102b3a.53.1796033063680; Mon, 30 Nov 2026
 02:04:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com> <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
In-Reply-To: <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
From: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:04:11 +0800
X-Gm-Features: Aa3M54qOhRD7Qc-wU0tsFAvEe0gxc4v-yyDHPcdd7I65vYMiCFCyE2CahhWvJdY
Message-ID: <CAFkd8hvTWCmqvi2yyHAXdUjn+7vgY1ED7WNRRC3gbK=xsmgWXw@mail.gmail.com>
Subject: Re: [PATCH v5] ASoC: qcom: audioreach: support multichannel PCM formats
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        mohammad.rafi.shaik@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: tTz7fN-ozOaiWsSYUnYfhKPJ0coloTwY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXwMm0gYhQUOPN
 BgbGqiUN4mh78fVjzbf8HT55IkVHi/zaN4mSKs37Ln4gYjs51cwEDYW0l7vzAcoHOh0poMfwb+T
 ER37xlFwuaI9NiGgZ08NeSPGNdbIG60=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4a29 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=_LpRk2n8-sDezK4FkoYA:9
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8OtYeXOP7qFg
 hSYSskcgLyomkiHiMtfrheOd25Zcgz5CFFJRStqyq9i1RaxyKBvF3yyplGR80+q5kP8/MtQAVSR
 RijdqqErNUSaPEgUZ4dHo+YiwnbOGesZcTp+MssQVkGQxRaCUdSusYi/GLwaJEGfaBLjJrOdK79
 mi6sissQgXXGSp61b7ieHjoVrSSXrLp4xCioikQNCEsf0+NgQH1YWHT8CCGEkJzQrgS5/WPOInS
 qOWMJpcBVKRYUyI8VnHTaHpf928kzrh3pl0ILN2m+O1y91TWoE17EnMnf80NSUfI2vBfeT2h7mn
 CLsNTP04sScJDoUlh6A2pRyOlNAcemChP5OVuGLVwWTZ+yA21ONJPhGn4Lny7PE8lT6+RZUPk3C
 oaNlDlA8NnN8TFT0H2k6HU35PJCuMKMhIcfyLFnPlVYkCSYe8/tcaeIVijuUR1JnjMIOlRZw1L1
 aih0AoKdzYzI5JjbFlw==
X-Proofpoint-ORIG-GUID: tTz7fN-ozOaiWsSYUnYfhKPJ0coloTwY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On Mon, Nov 30, 2026 at 4:43=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> On Wed, Nov 18, 2026 at 11:18:47PM +0800, Zhangfei Gao wrote:
> > AudioReach currently rejects PCM streams with more than four channels i=
n
> > the PCM and shared-memory media format paths.
> >
> > This prevents TDM links that expose more channels, such as the 6-channe=
l
> > playback path used on SA8797P Ride, from being configured.
> >
> > Reuse q6dsp_map_channels() to support multichannel PCM formats and use
> > the common PCM channel limit definition.
> >
> > Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
> > Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> > Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
> > ---
> >
> > v5: Rebased onto sound.git/for-next at fcfcd6db32adbd and resolved the
> >     conflict with commit 347e02073b08 ("ASoC: qcom: q6apm-lpass-dais:
> >     Reset the codec DMA channel map in hw_params").
>
> It doesn't apply to next-20261127. You might need another rebasing.

Thanks Shawn, has rebased and send v6.
