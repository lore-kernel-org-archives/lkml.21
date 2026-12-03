Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304591;
	b=k10T8BYBKmalVbX0KBVRi8gZq9yAlR6I6LTfRpDeErDOykpIcIqtE4dj7/dY+DaC3JQM
	 HX0Ix7r6jv8naYOhtnTyDZblRGzYKLNbvtBK0YIuf9+TY39zexvJ1bfZxN90tB61V9sSO
	 1KZMfuo66TujPOTz8kdokGz65tkyYqwIWxPz3YFi8RkQhZNOADLilZr8qnNojnF3skrns
	 PE4Id4qZ0SsVFW+X6yUKP3grRcg30zyDuSUCZzN+REOwcJw9MDjfJ/a95iDSenziAwajc
	 ut5GBRFfeXVLblyx84bKq9AlevUudqSjydNS0fcNtUaRh7eSlUwSSE8CwZGBtQfHwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
	b=H5gTciC591Mgk6XKggqJsCK3UolmZtKmfcg6J5gRhXoNgOAXbBvapQ4C8HErHQbZ3xrn
	 Nb/n3DSeZYFMkWaYcJ7HON1Mb5DhQBuExw94gIY8UV/PxF5thz4DI9YtjP11daLVhD14Q
	 NQ2gaWtF8cZHtHU1M4LEKs785vNGVKZCOAjnrM2/u5W/QMqoLe7SJUrh4J5Xym5BrG+82
	 H+nDUdmraV5brgFVc1DwxWhcRL+7hUNLnlQbj1QWGmYQwzLwN3g+lm+SJHUqER7HCiqjB
	 gHxXBEn3Oa9BlbwlwZqG//0fTiDlY38L2fm/bnCV6h86imYbNSQ6SrHRKPk2USklV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FBB606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FBB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGSUs757116
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=; b=D0Cpyu5cYcUd4Xni
	TCjTkbn0/iDIczwwid+GrRoNy8qHS1U0pxjqMyfAh2nErCT8ljO4z16yE2nta37J
	pGEam/zEUkrxb2SSg6OZH4hnKohLbWdeEIfa+ciGat+CAMfcbRrhl0Xyrazt/A7J
	E51Z0Df5bZYBGiu5nIZiNrVU6ulSSMpI+7hmRu0VsyCDP6Ov1PmrBTlFXuNuzUVi
	Ovg7ruEwpNADo3yOu/4787ocWtxE1NLw6PtqDpQL+MbZMeBdsA7u/QCaoQ4Gi0I8
	0a2/IIzx0euooH9rjr6rWjIYqrWXKCjIooJtUcvcwJ2vDsEdF1k5bUXdXVUtpYYP
	F8i9tw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhuty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:29:50 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so23736731cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304589; x=1796909389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=DdG0z1Vi4aamcGFQJ/0I2Poo9V1Lf0Mw3yZ4azVFfwdltdwxhP/qsCgzVLwFxUkKH6
         aPC6a1URfbeTGNbHdxMKKjk/xaf/EhuX6EI4ss/oWrME6iUb2hcsNpUmYg+L9BEsZNq7
         tdCDO99bpnPj46194KSCRIiVGJ1FbH8ELnsjy4mwFgrhoQfjpIlsSft7PrseZxBGkfXl
         9fhguGGGYL2vlniq5OKVgPye9D1HGpUBx8kOoG5iEYdvIVptPeLCm3beedNWlMiha4eE
         sZOXGlTqEr9BShQ8CgmyHk2MNfuxCcx4ZrBSgen6co9XG160+0Kn0fWeGDgvqqdltG8R
         gaZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304589; x=1796909389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=IW5u0TDa+qOgJwgo7QNXzWs1mEBtol5GaQrHnAuWtoTm7RdOQrGUB05kAa3rFw7bIC
         B3rzHCJtOeCDW0P3eVIw2hAw1mpvMSXH5cmib7bB8938MwX6hIM0YswCCOcrO8vEPbas
         YW5OE3HlMcpMcaqAOgUSTWE7VcD02IkUv2tK2wQHUo0wASbT65yLcKjIA2EHGOOcKI9j
         mNwbBlqSZrFJom6N8xkCp6Tj7a61/HNtXqh3LnrAalpJz+yb5nXZK/ZESu85Vi8mslP3
         j4ic/juJ8bm4xnS+Yyda6pRNEATiaHUL6KW0r4a04t8uLQfKW6/yuVXsMamqMm8y2glR
         kTCA==
X-Forwarded-Encrypted: i=1; AL+hErG2JsFytUrkU38qG5fdtD09GMWbbDxTnhcN1JZ+afXcAgTzBIGiEd0jFPkBLsx8kpYXXEx/7ZiywqXTPzY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8D3hg3zpI3pK5uOd8k2Hn0DoR7C11O+z9gmoj0oyk6vKzpntL5
	RXX20Zx2O3bo3nuQ0QhTdlTNFyuw3UycyZY0grKPmmNdYvE4W2eyC6d4giZMiEZpaUnMKZzxb02
	foUAxzo3AiZ9a4/pTN6al8tSjP7/oX8RCHlI97jRkR+qZiSQswSI2AI+PfAeo18LZKgo=
X-Gm-Gg: AZFdTZfedTfAL+2MWJ8g3XXd1/jGoRusHRHfWlcoD84BrzqmO4XckHXfg2A/5JqEKVl
	3Va/UTvQ8JigUWblalA5C0wrOWMIpOCB4plAZDym7y0dm1MTQXhgqtt8/MJpExBTh1O3VuZUk/B
	hPq2X90vXbxwttRdpceWcIUJ0uS2A9atRJt1PHcuBSgoKd9EfkZMh/K6F9Iwr9R6E3TqNnqNbBy
	b9/LAC9wrwT7MjFfKr1rgK7Rs/evUvF8s0spW8z+qFEOOKUtbl9WXP4DRs8ACpTvMiQG4Iy2AXZ
	4xN7r/ex1wzD6hbTgwGlGT3gQdOSxm3vhxljPL9ZJSZ51Y2ypVHu1P37SAns/1TkkbyiOJa7zRM
	eLFrGCocBLI/Zr5b8okBDHbt8xazQsNx75BB98bHzpv1cxfyIv2O80QXMvc2shIbFGKIr8Q==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981841cf.3.1796304589394;
        Thu, 03 Dec 2026 05:29:49 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981191cf.3.1796304588852;
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1468977466b.29.2026.12.03.05.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Message-ID: <a58a2278-c682-45cd-93ab-af2b970d7b8c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:44 +0100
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
Subject: Re: [PATCH v27 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXyNZ7Nukwsjvh
 36YbDGxp0O4LjGHaPKLMCVkT5YXHWvy3dt/Df9AAmW6RYOfuNU1mLnCgCcrKUPDR19TPaJT988I
 LqUSR19fTiNguv8Ii8pWgB6xIZbSeRp71Lo35Uj2hpm+9cEbooXruElylN8uzYTjbzPLeWtDmAe
 3z/4T2aG+G31Q10oeX7GMVr8qfrI/aMeHsY9lpdo4h1DxGBn0qncK1pcIbW6+GEk8KGNywurDol
 yeS9TIutOGJQFqSiHEnqK1LDb2Ywkh9UC8IFDF2DN+eH/nAYKF5ZOrMICbY2t4/fyz8NNltZAOX
 Fbh4ma14KetNe58HwBqDNzvD44m7xgio4Cjf8q6xGvg/TBNteCosOBDzzhfdhWJzsK4fKMLUHOb
 FyZO+IeMlLgp9BfyH14DuhsM7fnTRw88Lkz2z12bxMDaK8R9f9OjUKRMsjDscnaSL5GrJCJTe7+
 LerYo2YC9O/Ky4Wb6EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXyaF0JJZXnlAX
 7cX4V57v9GMd5F+BZwmUSh2vh4qgcSkXS4JQbf0ZVdBOAKdMNfFQPv0y7AknH40NPdwHsRaYyte
 fka55OAykHMJI50gs8R6QI7sVCjrHDs=
X-Proofpoint-GUID: i0r6SdWop0pNq6d4tjUFCv7LGtCTKaoY
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b116ece cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: i0r6SdWop0pNq6d4tjUFCv7LGtCTKaoY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
