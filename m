Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647808;
	b=qxb9Ge+LTdSi7Vf+r+lABE6af7ygXRLlXQPeNjfCBD3Go69IOxihmjAF37kklAFsMvyD
	 Il3YtvlZBF5lSTEVY1chKJtq0IQkwS8KwOJiIkG+xqC3njm+UA9aK7h7hAOhsKkNaBzOx
	 6KDO7IywZGHYVuFIDYwAOyXb/qYko0qxnGzlBNTNZITOCshSKfFxfSRoGRQjrUgzpGwIB
	 P5uv2ex6wt5xmLxYyR5VwCzyJZNc+3urE5AEhiExqnyYwbnEJuc2zGKThLyp7rFab9m9s
	 yWBaCy7xQViAOIsZz0x0cNEH1r5rTC5VLK1cRCSmTjDv1WuFlVDRTTTs57xY7ADQV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
	b=Xj6ZdF9lQWqGYV+MFOpPIhmkTtV5oCM4x6tETNdFvRLA78d9cT7dK1p8U90y+RE2mkWv
	 b6wqtcqnQbj7rcJpLOMx1vL3UGEZaQgaldYjVD+KjlAcZ/BiJzZNX5DlLB3AF6uvx8W+o
	 Zomm8WpGTLY6bFGv5/senJQbbCuU/2+jnAB1HWuoZtwIp6Kf08dvhlg6qlJYoumw+1dE9
	 THy1pWYQM4lV2iB/VMQID1Uv3jpZv1nFIEqfuASNY/suK3aL7TWQSbH+uo1hAYFDKbuKq
	 aTyZY27H5DE8CBGHhev1544S2irRUqeg14GqOE1/YmPzzigMMI7IENoz6fzvPW6WYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66489606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66489606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9ekvbnx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j1PaciZs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQB4s1408788
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 12:50:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=; b=C9ekvbnx9WW9aXdS
	zrh9/ylDlUzuOW23+Su0TR+OaQoCW7Op/2bAG2F5t/VEBD0iqkDlhvXnfoYYenNr
	RfDx2M/R92hBI+18Rvr5VAWzgS0asxrN5M67CsRqU4WMDpHM08m7At99wCsjGcTn
	21Nu/7w1mkGSPtb1FRgn26cytojVatAHlYgR2DMMiU2cM6RWrDLJv06DVf8j0PaZ
	zCO8lFtdNmV/kjfcWqn/lZZ9AttGLTOuBSX0EaEtDAMNaOxOhV6KYHJrE1TDyvS9
	XfSktH+itYAq0kBagwEmQuO0rd5mPw0aAtBNArFsBc8YDEVqEgRp2zlF9NafpKtH
	mzL6kA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvykxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:50:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53657d237ddso5665431cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647806; x=1797252606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=j1PaciZs7DwB24mceOu3ZXRAmxWaFS8EuHgGoqrEYJu2WBAsu/mA/gsoO7Q4cd16zJ
         UjfMTp9Oe/gAWkUlY95y/S4U9R+FDycBNTy/1HemGC2TEtAvv1QP+1RLrLkRM20dg3UV
         CA5ljiSN0P27TWjiPsaLTnQSudvTLh2g5TrTLoO3yzFnKRSSPj5U5pJXzSM9we4B1Ky2
         uSweYvmHP97M1PvA+0vcQg510EBnysXBlnJtPoPTvtG5KjPc97vc5SyNKfXwif09XkRd
         7O19mLEBcWb7AU9GIvlvB4Pt8i4hQGSN+hc0UjVmDBh49HzBEJidMUyQcXerohblK+uw
         B6sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647806; x=1797252606;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CD+cmjFStMF4SqLACD1aVX4p3koDGB66JjCt0n/Jqs=;
        b=dwwpV3WY0PjQ4HHnQbgOUjPyw0LKREOQM+gZgg9O2rH8BfU7fe7Rn7pHIa0coZCwtu
         KHV3qbkQD/GExtaSlYTj0qbpMwFIAluSBLIRX29xVLvWo5vgmqTxpQUImZ1sNXQBw5PC
         THeIqVJ5/tXkXBaMniNfUzXrf/VcVGjq3ECn592zetfttMkyPWPOYAtuj4+NZf5/pWGv
         GYqVt3d8qOjmPpSxuVFRDBK34s/POBBT/fwjo/6Ln4Rp0ZyrlS5WeQB3sJWn28GvzFwE
         fFjq4PWbD5Lv0B6jCSauXsC9OTC2UmtuLJ7e7gEoD+YTn5iwe4WVmJJhNfynS7TLKehM
         +jUw==
X-Forwarded-Encrypted: i=1; AL+hErHlqqg+228xJhcLYMEgl3fPg4cRh6LWcn6QSRyvNnkwMn1puizYWCl8kHCVYMvUMDcLcF7qlSfE6Mg1EWo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VM2KoK+mE7u36iNU+NofyOq5kigKoKyVm6IimPspPyrWn9Cva
	s5RU8wFtb5u2IrVW7HjyEB5rJEYSdSqXj84XryX7Tbl8sK0e594QgnS0Ziwgxrv79XC7bmstRXb
	R2JDpap5enVpe2/cKlrtgaAgguSMYYeBBE7ren2noVap96/2onHr1FGCBVbVIIBTJOek=
X-Gm-Gg: AZFdTZeV6+bnpp526bJba+Eahw6o3/pcz2Zv4TQMHNCWGNBmWN0a27Q3rIsD6uFdqBf
	s+x1bkJSMd3bACTwF0PcamExzLaoPHlnM/MMnUjx8Gsln7WhT/TdNduqwFXcDxttlTiE5RRY2qi
	I3MemzOW3O72oNoIKMZPUMUFlt0um/lKfTlCokXhHWePdvOFusYN8CXEJjSN1a76dvdbPU8ocft
	jsFFnn7FWUQjqnabgEMElE6y0m/t658J2xnvMe3C213Ylx+TIEweg3CeS05FDcDIk44/EhdX5L0
	E9+XFalNTVheJabmvr2/MI/uuAvK+lv9oKdU0zAw/PL/pVwRijo8d26exQ4nHlSvoXgNKXjwdPD
	QwRBXioQ2cSNGksqKo4xDnCwHK2riEBubyX7/OU0o1EtOxu3xZ8ls2MJ6cu0uL8sr3yz9lQ==
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148731cf.0.1796647805519;
        Mon, 07 Dec 2026 04:50:05 -0800 (PST)
X-Received: by 2002:ac8:750c:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e45ebb3a4mr123148221cf.0.1796647804819;
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.50.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:50:04 -0800 (PST)
Message-ID: <c72ff4f0-89bc-49fe-901c-ce9748120234@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:50:00 +0100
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
Subject: Re: [PATCH v28 08/10] arm64: dts: qcom: Add psci reboot-modes for
 lemans boards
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-8-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3yu2vmlm73gukUOPeWGW0UqHOpua7Y3N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX0tDlKZ6ow0Mt
 M8ejvdIFTa87d0MuMX+LENWb3SsgNTp0+7k/nkHfQ+D1LfTEsCYCowRweIYOZLKbdHSeC88ihcd
 ThnoN/7KjdUJumFPMAeWTpKgUgAyyWebkpUuQBr8OwHxp4Ka9Oro/KurcE/gZWXEqgXeEapMknP
 mIp8QanPGVKFJ1yVOtCjRHoXuSGJRU7c6ADpfqFPASY7snGnO81LnaXAMjANX0Bc6oPpAodLERr
 s7nI2L9+1/dbT6v+P2DOs8mklKtW/2p5aiCNmCnwls259j2yQM9KTfVxpog6d6QPX9hUtOTd3ow
 EFMXqK9mDFrOWU1Xv0BYkFUfgDkDOo4lsUEgdwoOKhbnTWV8DeJbcah2huK5fjMmo4EcYXJIbFJ
 vp6OahjcmlulmFtXsN3pg34oHvUerLgughVYpFd3mPG79SobtKsFP1AhOKUpfS/DI4SaqscIsUe
 XvsAgT7ZSCXnXvjIkdQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16ab7e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 3yu2vmlm73gukUOPeWGW0UqHOpua7Y3N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX6Ege39Ty/5pv
 5tlytFRcEojAcwqO9KsREP/SLWC8trmQ3WzBRjD9jurbTuBFv/KiBke0BcMpFPAVX8Zjl0THdAs
 Zf+xXX/r6iS2L+3LgKYlAWGRSnDPsiM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for lemans-evk and
> lemans-ride-common(sa8775p-ride, sa8775p-ride-r3, qcs9100-ride,
> qcs9100-ride-r3) for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
