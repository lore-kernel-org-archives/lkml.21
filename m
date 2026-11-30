Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032189;
	b=TuMtpbvFj8w06bbosr+3a2vgrjYxy1WJEJBxIi5lr/LpPFEq8e8kkqLBuGZNTrQ3zJsU
	 0YyidIBVa2NqE/nQhfeukZChgSA0r7rFr6WOZd/nAwAhQVnNopKKkUURbIP4IUUvqZELb
	 X/sPWG7Y0/avN8CXQKAcGampI12xhAtlekKFRhGL7GHkfrTETibne9FuzBhE9V8i58+c1
	 EJrIKtXMPbO+KgMr14coMOdPnLR0Wv02ULXvWRAI3/V5g5TgLbWTe7/TVBafHlEc8EhsS
	 Me635EjgBCGIHnow8nKSR7EJ52RpISQhWXf1WywFk+uOF/V+B+hKUDzlDa0XkP27K8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
	b=vaU1wSdFIdDKNOilFto1CcE/9tEs2FudZKGnUVtVTnOGCGbfIo9gKxwMiPjdacBOBGYd
	 0/4/e4859QIsKvrACCg8Y5+rmuh3GluU9UzLPvdpRvgqki9bNh7a6X613nIKEWp7pouUp
	 6731ZFYX5z3upzuequaBmLE2rsJObojVlIFvblYJZCypJrV8ZmrGKw/gxmlSGP+oKxQBG
	 L27FBtvcQ7Ye7BcpofWJSF7Pa6l2KaN0IO0Fq+kqLFxFSsAnUT6ZyYkdhMBiE6WQNlzut
	 zpHdtKdbu+vcGiKyTQVvkJqXH/i6XzB57qTBzIrWXzn7ePtgiGQ2cYdWXdjRO0K63EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoMfNbdL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C44606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C44606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QoMfNbdL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrL22612600
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=; b=nwo9AGYXq0vnOoqc
	7kGLlGJZ5gsjrGvszDolWncKd2D3JnO0dqeNoOTD/Wc0Z0iJcUAmc3480EgdCveD
	ACsiBwYlh8vcL0mj4cOCndP7XmccVEs7JPYCi0EiLxMVjK8oykaggYsLOxxox8Sg
	mN/jbZHa7mOvtL8pTPyg1jCMSpb754eURLI2U667+HebA/nQsWYQImVLyYFSeQpB
	8P+ybwuujP3dy8QJEhFMOezH+wDmIBHldL6EKB1U6kMQdaZ4ZBKztewUHdzsLvfc
	+ERPHt005AFTy3IpMHikCQfUUx5jaD8hKLRF5jQtX5yNsuPC0m6gRvYqBbGB6NTj
	xYGutQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus2e3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:49:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so32398051cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032188; x=1796636988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=QoMfNbdLQGxMtnIrAs+tMV4iIFhcTWE3nrJNbv8W5BVWeLkvGhl5K/qdqY0BclvGnq
         g/ZhW3vWKn5pexpjrz5838QxMQ6AKrbqOlCwesq0mbjbNakM1wqdFqMqVh+mwKlnEn99
         4WH2NnE67N69XPr1YS+y96Icwz9UcpRhVUKOiTy9F91RQSSWwEo9uQlRx+thVa/MtM0W
         UT/68gKObwIp6OXu3EsInWMPb0tMy4CdyeiHORXcfuSBuwddJtXlaIXK5YObhJLTbV0f
         YN6tK7seUmTrsMPYUzA5eAzY4a+fRvpsuoNVx9+UAvD89GLD31DErG4QfYg0GcdgH8Zs
         DRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032188; x=1796636988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=e4CDzzzTItiEHOR+ZMUeAOC64A/fTqEBLEFFCyojDrRFpIXsLsqPUJgt1aaQMahDum
         8ngx/LFcjj1AVRE77KykyYxswlqO17wYFh1XfTm2RI6Met1H0eVHMEtXA2g9at3kFcZ8
         bGTGIKkEwrDvjKLYfW/t43pmx+/8Nnak1RC1AY0BFfpuMdqZol8aT0CCTfDZu/LssPwD
         ExMYpYcItH6Ac5aryTOZBJ8ysPxTQ+FzSJ54WDpP+ziHLgPsTfrqNiw3jijMJHxROdlP
         3N21fFTDU+vvYJxgNSDayJF56+lgCXJEoZL43YMOS5sO/2oroFePfsKNLO8AHJxyYU9T
         +Tdg==
X-Forwarded-Encrypted: i=1; AL+hErFeWJdFWp8mHarjyHq1LyXpoSMC1Z/mTewq6xVeU2rlE+ZL4yd9uYzA4KyCyEiTfx9wTggHSkOQt9UtX3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+h95rpRr+/CSwxE43pwIKFSZRwk3InD4VgiSbofvxU0IHxvX/w
	PLMacRK1wiSzY/gOJQilBaIs/hzr0cmb+7ExAko72dXJlnTxIcWyr97P5FjADTLwzlChd4PlWsa
	MAkKOdi6yydB/mzZEs9K+1aVBKjUARjxX8yy7cqPOTV4Uyq6tUJXuNFTvUQE77WP1ISo=
X-Gm-Gg: AZFdTZfxbhkv2pe7SFx/kXfkkcg5r8cLWbakMhH/qputge9YpY9ARo35V+aE6c42/sk
	7SoAux4BUpgLZ+7hFn5qohhwWIzre7FzY31QU0XId8nsa5LRGa+PkUKUbWRfzpaiTg62VI28iBS
	jKOBRocZNZk8KHUI00FOdIvueO/Wj/57C+inRpBAxcvTjf2dAaMH0doo9UTMGc+PKlYcUxWJpRt
	Wo1dY7Jsf+Gp+tWzLiwCqDk+cuM8djC2WyFUC1jUyaLE2xSHziCxIcuDy3pzZZ8nujTe2KUWUc6
	gyCpLfZXXItZ4IAfriUbYGx44btntvsnFiudGU+ipUGaPC8eWFO+t9InY/3PkVkoTihM3Z1JwHt
	MXMVb6qqxhjRqkta+JauyfRfv9fw4sP+uVFyzFsYLdGl8hqDaGHMr4GfDhYaWe8SyrWxCUUM=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177491cf.3.1796032187769;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177311cf.3.1796032187418;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:46 -0800 (PST)
Message-ID: <5b3752dd-5c08-40df-b197-c418e97c6e32@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:44 +0100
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
Subject: Re: [PATCH RESEND v4 09/20] arm64: dts: qcom: sm8350: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XNd2P1MHY9ElLCBc9DWMPijUGGR9KsE7
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d46bc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=XHo9SNCbuCHclOXYq2AA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7zXBKNaHjSI/
 toxJ3NNq0JvauUztTAuLlIt4u41DIBF3WnEJxCY4xpnHfOb3YAV4uWqmyKGsL1AyVBhQAEpb8vH
 PAGrNjn6nrG7fMVdNgkoJEFCvumQ3U9alLdjA88wWCPv+jk3mU1SKQ7JlYIJqWXjaAer7mJ9NEG
 P+rgw6yL4OJepHrd6a3LBkWki6AjF7pciCAQTgzbZcA5N1YrQtuVp2ApI2PX+CTz9IgYwxHgi0g
 3JcY4GywYWZNfKunA3soH1zFu1lBDd6727isuqPucHo3hJ2yo+2W1s7/eUsfxP8Jboyke5Ugplf
 eID1dSQi+WAdRR5YKZ5J0DpENT2hoXM5nm+jPWFIdhaVmczpPO1F3vRWNkavVhrA7bGnXGXAKNu
 S6TYWez8tkRg45J1xx9DWTAWm9e6/m2MBU0yjOQWc1a1i3IU3X4Na2ylHCaEOEXGuB7oj8/qo0X
 Iv79F8Ge6M/51C+4vrg==
X-Proofpoint-ORIG-GUID: XNd2P1MHY9ElLCBc9DWMPijUGGR9KsE7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwlYscEFJBjfo
 JuXWPdy/oAq/WJsq8Mi3Huzn+aFum28ncapIs0Aq3FY9lIQQF7VsbVXHXtPtuxL2hcgctZtQO6G
 dBXiG2g2JasEa1KeGQZdcPLg0yGBZ+Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
