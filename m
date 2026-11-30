Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042247;
	b=q1VqtJLIcLkb2UqFVv5kdbSsVnhkr31hrMeBnsQXLwCWagGXPKukOXDK18VEeVIm44/S
	 xvI32oWsg1tZyNNwvcJVNECwmLlDoNf9GvQir2HHNszyPQpKowAHWvdPdRIq4n/mEazgE
	 KTsH2XfRH0v/1VShDDaJh/KJ/1lAplIjONoIYft3sGDF0AwMJ7PO4IT0oJJ0qklMLBSKC
	 7q6pC8jCybKBQju0wRX1oC1Sk3f7Rxt5cyvgVi/KvNUzWIS3qrI3bLGspqzpGL7Ebpqq3
	 qOsQhM41PgZ1OD/mmPORbuMjOsTLLLScoOYY8zYKa7Z3agN9sOakWjaj+uA7UgvYbfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
	b=r0upBROlwpsdWa1nSc95A106RuBDxfuzaoTkVcc3G6u/KxKFlrnvSo0e9gCxrTcL+uZh
	 bV6nc9lSIT9he9nM3RtFQvhE1+wVjzdT8URkTS997YrPsLEXPbekoX6utJuvqFctOFi8V
	 7pkwqtOzgN3vCsk+HaWsVsZaS/Ts+PQTpDwQP4oE2nnf17grGGl25g4xxtMOhzkNDm1Tb
	 +0KmZevM7XTf9QQ15GVTmOc3ViL/RcP5iCQi7rDazl5CPFAjeMT6LCvQSfVkZsuOUZlAP
	 2IcRbyAQpX+tnjlIEYB7GF9UZ7jUJKF8e+gfZoQE6D537/UGHoyK3xdv3nOQVpxlqpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j71GO86Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Om/MazyP";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5415606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5415606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j71GO86Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Om/MazyP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ur8i576003
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=; b=j71GO86YMJFpZyCC
	desQePCmD4ef9SOxdikakzow31PS6aEKbn1kub/L8d5pekLl1C0XBfc90fVNGPQe
	uVxkEcOqzjvpooDDnkaRDvoT358Y9aQKFTf+1pnQ2D38uThKk6lxedsaak/of7HS
	69ZRg/3ly2/Ijrzuo7r4gjeQMSFTSvZWzr0+ZefS0opEXkNPRc2iTucQQeGWgGD4
	CcATILMq2Gue1mHYzE4xwX39NAxUu4m04kJhja/XlRFcUDcJrRNkGfFMUlXelbXL
	kDCgxqRMP2Re0WRf7lR7x6IMS+68mHJF1I4I+aHBd07X/GbgdsH5BGoxwJHN3mk7
	RwcLZQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh8ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:37:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso133449485a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042245; x=1796647045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
        b=Om/MazyPao/ScXz2hx1PfeIHSNs4r8+47bWUlao+Qzdm1dycY5OaA7ZSxGdq54Rh4d
         Dq6aClkgZ4dOI+WiGSAzaHcbMg7NLsfaiHONzipRbxQpO21XlCS5tU0nsWyXPbnrG0Qq
         ubxM6sYB0ZJYxvgP16qsbNyOr01ehSFqv1/TuWAq2cZuPBIYmtqJyXtYU8Z1G7duFdCp
         X9hn89N9eUJDudQ7dQQzpSXiyPlgjPn49eOlKIba3uzgep5Zlpo96C3RYy3p+aDGSN4A
         oWwXhEao9Wz2gu9rFa8+xfvZqm2fGRL5F2/09ggAK/eKgPGLTM2M1EwcTw3E90hOhDkr
         bdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042245; x=1796647045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C07kZFaZ5FL/uc0uvOaoDLdlpYOEfralB+DPM1eNRbg=;
        b=tgZft1HlH7cWULpvZpGEkS08oWWxeL5cBrj2xIQQMdGJ2eWwoFXIp+7gCpQe8sTWpY
         znMKxPPb3JtldpOnoDEIpaOYJo2itpAQ0GGIrh5jyG1pnrjgGyV9QlD0fjkZK77W42fd
         8/mhLanSrxSlL1RgzgupsdqVxYBI3uB9ENmoQbh0zk839vmJG63itzQmIEszyc7XBIbw
         CfIprXi0KjEH3/HmYGnZsYGp/ux07PImHE2/GHpmUtPmB3dgvLkpsJY7W6jhfPOXmTG7
         NE0XZ2LctLhifl7unMv4Y55MMsupH3UPN5bRFnhjZFtFTVKY9OFdwx/rhUFrOAhesagg
         8YBQ==
X-Forwarded-Encrypted: i=1; AL+hErGDE6XB7XhquTZUKP+lBleXGGeNyh9aLzAn5lLS2rpebb+6Y4wMzzOAvmGue2gjAHWRnAScYf1Pi1RJBnc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vNYaNtBAl62SX74fdgTt9/EIPBo33dA7f6TGv9Hg65UDYloLw
	RwBdG/rZMCP6TSnHb7FysB3OUsWbS67fYDyu/JGp6+ChdPuKvBcPdk2lF9NMT7yqy6ZEYSk5mpV
	sMcocgBVE9KvyEoyc31iLg9Jl9d/6uC8Zzi1ztSwCHppToQz/+7SlN2R7MWEiEosedAg=
X-Gm-Gg: AZFdTZf8NqTcdsWrOJwaKZXi7mplyrymCxHjZ5yteR5XXzcdMama1UMWMFX6SGAZW1T
	rUsMW4mpCsDxXbbWB3lWH0mp8SecE8MnNMmjUuDH6+ruFyGxvtxV1WeosZg3CXm/iVoZlnQGHfO
	lf5YqfUFJXflJd4si467xKSQqAOCgi1aOW37lusfdbyFyMo3QJJkGPWwX8iQ8Tzhn+F8R7OYcYW
	Gf7+xgwtqq1XU6lO3QIoj1k6WwqI2ngnbsmNXDMJVOuUlu2OMO35voe1zTxohHDNdcjhnpy5hVz
	V2sbRjnrhJrsh8L3zFnDN8qTomgbysO4CVTo8lhx+BicB7Bc5gAD4g00rYADqLDVuEXu3Jbyi2v
	FZXUIR9xyn87rc3wszL5GVIRMkgkP8q40YIB5qdDvwMdD8/L4eXW2XMElg8TVu8DNy5g7KNQ=
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr450462566d6.1.1796042245011;
        Mon, 30 Nov 2026 04:37:25 -0800 (PST)
X-Received: by 2002:a05:6214:4343:b0:921:7a0b:8c4c with SMTP id 6a1803df08f44-9217b19b4afmr450461886d6.1.1796042244586;
        Mon, 30 Nov 2026 04:37:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae805751f4sm87326961fa.40.2026.11.30.04.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:37:23 -0800 (PST)
Message-ID: <8de59ddd-c797-4b34-886b-a76bece2e2c1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:37:20 +0100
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
Subject: Re: [PATCH V2 2/3] arm64: dts: qcom: lemans: Add CQE register region
 for SDHC
To: Monish Chunara <monish.chunara@oss.qualcomm.com>, andersson@kernel.org,
        dmitry.baryshkov@oss.qualcomm.com, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com
References: <20261125082055.488583-1-monish.chunara@oss.qualcomm.com>
 <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125082055.488583-3-monish.chunara@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX6rjGhCcMumR0
 oiHRKEUUyZD9awMxfLUIemMdwK5NF9qHmKJ9kQXpOQw0FvoRq5k/0mzBsNEM/u9962hDISe+W8U
 Np5N4PuKKPxtHv3cBOPSGi+y9kH4Mjr8/Ex89nF5DR4pLaIeeFRXpmPtx0tigZWqQyA81PQFfSY
 mE1J+jIdOYiIKsz4OpCVTwdfGmb7Ms4JMZ5GUyECgrcksQyEvui+Eh62ZM2NDYcBe6z5wI1Q+9l
 yB8OYS1UBrGsyvil0ZeqLmL9tmdlWRCd9jNuXncv8S8ZfDLJ1Te+JHvbEP1LdOYKJtN0yr0G1c7
 rvjjw/rpu01/NiJly6bQo4AcOGmEMbvoMN6evAxobNTYYAOhm20of0m3UduQvEvw+6JdjdfivSP
 nGXn/5GGlbROiwZQ23AvXgTyhCUex8ImJ1awwlbtsRPv/vAaJoDVGkC8Um7/BuM1zBGpcE52NAc
 QqsKgNR9IvrZ3aXYSMw==
X-Proofpoint-ORIG-GUID: 18iGZOUpIr0uObm75bdgX8oD-k25be7i
X-Proofpoint-GUID: 18iGZOUpIr0uObm75bdgX8oD-k25be7i
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6e06 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=x4N_RB_AA9w6VKicjzwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXyUQxNdpqJxZk
 sTISNTtRfDxZSiGVbLQHLpxzl7ux/lUIaRgx0wLEt+h4ayAvC+ypbeQ3kDivh6YtnhSrp/K+Fnr
 D5n3jYelcxgWmP9PIrylf1RxwhbdapI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300050

On 11/25/26 9:20 AM, Monish Chunara wrote:
> The SDHC controller on Lemans has a Command Queue Engine (CQE) whose
> registers sit in a separate region after the host controller registers.
> Describe this region in the sdhc node, along with matching reg-names, so
> the sdhci-msm driver can map it and enable command queuing support for
> eMMC.
> 
> The controller also needs the XO clock as a reference for its internal
> logic. Add RPMH_CXO_CLK as the "xo" clock for this purpose.
> 
> Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
> ---

Needs 'Fixes:'

Konrad
