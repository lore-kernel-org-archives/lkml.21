Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503717;
	b=wSHntvT9HtoOC5k+ERErJ5aeWI3ANR1yT7nqdaowOytAuieD/8027jGxfade4mSGEh8F
	 jSdv0AC49/a6wauLYxwGW9ckzn8oQ/3/Z/7weTuv0xQKP8D+p10cCd/8/bwzYUsAm31Fm
	 oGtprIAHl3jBfnKrP5jF8kOIRzOwYEvWSRgaktjdj8yv24C6HGiirFxOKTSNgaPqXBSIO
	 F7CyoILlbIYXoD9ki87UJ1MOsfyEW1G08wh9ZHcQkNh74TlX4gjifmYFq1uy9QyeTqWlW
	 frmPE8ZXB4O0vlqb/1lJxLBAsxXhl7hwWlMj8MYMpSl2tTFqPouvG3YU1yZb4/OULew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w5cgjDcBJGKGXVatB0gbD1N7c4U5sBo1MC9faeunlhg=;
	b=Zq5fN1wyTps5h7QUnJaY/qr3xnK8dHnz94VbxfHgv8RilkuEnPheKW95DADA5V22TTNM
	 ILmxvQ/Rtx7Al1BlDjXEcfFuYq3krwwG7eBKiI6Sp6URTrcYl12XlYF2+Kn+xd4s18weR
	 zQyR4ys39dawn+Kw7lFWl5ZaKJ2B/sFNBtfDkNL8QCqzCr6dC+kMAmD82ouQkdpM1Qoj2
	 b3YURaDwIUxE9myfv6vJk7fQnYYr79kRWnOBTO66bhohHlPuyvt3eh1pNs9emDpLTwWeU
	 9Iz9TGajlpb2YxYyxEsUG8zMqPEpAiom76221VXmoTa/CeYyR0Lad+5HLBKPLmdaPeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFtsLe7l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZEBTCCx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10C5606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFtsLe7l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MZEBTCCx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bipU2773866
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:35:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w5cgjDcBJGKGXVatB0gbD1N7c4U5sBo1MC9faeunlhg=; b=oFtsLe7lqlZm0iX5
	Uab3fuVu03FFsi+wmOvwnki0KOCAR74re1EbVF2fU3GOVVAFIiVDHVv9Y/dsdw4O
	6Bc8gQPazOnQ6GZBZR13Prfe9xY/c42fzC9iuFG7/cHSdxgwlyjPKGmFLHamWf05
	7yASkBMYRRTq8YCHcHYmH1OWDFw6k+K/1Q2VuT4NRejtvzO4BIcxEQnoqjmIew3M
	pXg7zn8kBwEyWIckhzQVE6HMj16iotUORoUR02TKsnVANHoY1iZhIYiNu/NKrovk
	Dd/3qlYjHfB3+ycFnecOPzoypYdIvNICSm4K4+U2g87Ruq9swqDBFIfwISxj3ti+
	ajjYGA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygsav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:35:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so127005385a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503715; x=1798108515; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w5cgjDcBJGKGXVatB0gbD1N7c4U5sBo1MC9faeunlhg=;
        b=MZEBTCCxSuMe/vsJhzSrwDTyb3pfSIno5JBL1njL3w/Thll0mPSa9LBiX6EPBADh6Q
         5Ds3MQ95eoCy+tHU0NkHkD9y1UovHh0f3YY3ylLYKoPiel2h3iNNzM2RkM8RMoF1QlP+
         l2gGYNhB7aBHiyJRfX3IwvwTU+Z/q1oIHBZ7FMTHs7nz2BNclT793fHHk5S4SfpNUaS1
         nEJnaj8P8OAG1iO081M9cIUcnI6RJ9lu4QlAW3CJaXHvYdMM0czdc9AS0iBcAMASKzYN
         XEe23bqGchth4Avgh5NYGtNhACEVUds4rUQZIbB+OBW8w7XZ+xuVdHV0sBO+AX6mrVUN
         aXDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503715; x=1798108515;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5cgjDcBJGKGXVatB0gbD1N7c4U5sBo1MC9faeunlhg=;
        b=iGD5HE4bsRBILhM1p7T1c5SBhcO05ot+1rGQRTlzDw0IUzFh3A926UQ/GSdBWaHAXF
         Q/Ty3So3Yz03uOx5QuyjdhciZJXRYU/G+TT+SUdHTNiTLsUQh2HT7OvLy6OjOuyVDoBh
         2t1bdSZif4kZAxhIctkA/+Zw240ZpGN587HQLYKlF1keoBvM/a2QnzckKDqmU73ZVyWE
         SiDuSQx2/sOM2Z0Ov8SDReq4AXVrLYa4h2MLbzzhU41tjimW1mH7HRf/krHYvzm/KbCC
         3pWF7HcUhUMrbe2cdFPzQGsadgGiybMMf/BcaRhRVaD89t71pNo2SEHTohS+3NSQi9NQ
         Aviw==
X-Forwarded-Encrypted: i=1; AL+hErEc3UsidHz9HNEG/RTeFkET3nJnXkVaLVhsBbLhj8voKrnS8KGZ+ZNYmCQxK4PjCWGjdhrfWC+0AL61vWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uENlV5CJiGyLWMDBjTQ2Xmx8nQghdLg8ZK1sxudIYovqECJCzyK
	sgoeYuDZ1WJOWuPinGm5ZJlJTWLsTp/6R+l8D24CtddgR8GSC9faqWZTIjsjiYq7Z4K3QvCTe2H
	/bBqfF//HgcOGMdLBF1ZVJlMBfT5j/sXGPDTI7pqblLuuAJeYOcezneLtb4bymzvwqxE=
X-Gm-Gg: AZFdTZdyMk12e9/DbD7fk+kbrCMmYVEGMl5N/cHwHnidTg+bFvW0wSeAcAXm9HBEgaw
	CZsyyKtPf2d/heoTSfON/0M+zSn1ElVrhvq3O1qa8Lczvoc+F9sKhIJjez5+4K3Z4dohU2rEV9Y
	msewlPxxkD3wBy3kKLB5fm378xvgBra7Dg5ky1sxcwQd6MbgtphhCzpyhjsXZXn/RBklnZcrpt5
	fcqD9G292dL7zoICkTWOVywBdFeVSptivM9kkR9IwS81UrtFfzboeEKIyFf9SKJoLl2FlM6+ZQd
	qykuccI2MiOXYlaQ6HiuAJ+7t9U/dYcejv/Ri3iME9tg34JsIqPKCwKH2RG8q+r23U3lS+0OugI
	N86RZlBr7QC4kEKwU7+K7IFt4UPboTUJSWp3B2nz7HWF/Jc+/4E/AgpuWzmpkGJ/kRNwzyHrK2p
	kaOQ0tJlXi3AvceAM/PzdlTU6bEb5A14qBbbhnW4lz3t2qSw==
X-Received: by 2002:a05:620a:398c:b0:949:8119:6702 with SMTP id af79cd13be357-94f0e97a40bmr157664285a.10.1797503715049;
        Thu, 17 Dec 2026 02:35:15 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:949:8119:6702 with SMTP id af79cd13be357-94f0e97a40bmr157661485a.10.1797503714515;
        Thu, 17 Dec 2026 02:35:14 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:2ac4:854a:c10b:98ac? ([2a05:6e02:1041:c10:2ac4:854a:c10b:98ac])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm12226126f8f.8.2026.12.17.02.35.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:35:13 -0800 (PST)
Message-ID: <933657ec-0789-43ae-8843-3f316d0b3224@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:35:12 +0100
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
Subject: Re: [PATCH RESEND v12 0/5] clocksource/timer-econet-en751221: Support
 irq number per timer
To: Caleb James DeLisle <cjd@cjdns.fr>, linux-mips@vger.kernel.org
Cc: conor+dt@kernel.org, daniel.lezcano@kernel.org, devicetree@vger.kernel.org,
        krzk+dt@kernel.org, linux-kernel@vger.kernel.org, naseefkm@gmail.com,
        robh@kernel.org, tglx@kernel.org, grandmaster@al2klimov.de
References: <20261204222334.1085123-1-cjd@cjdns.fr>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261204222334.1085123-1-cjd@cjdns.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23bae4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=c92rfblmAAAA:8 a=HCG1g8phNPD3FzQWi2UA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX8644s/Kt5nba
 sND6rOkZVKJ4h1YqC1F3vk6CAa3Wx44SAtl1cFws7wsxt4Sgq0zf9iT5D4vjI990lhXyAX+mSRl
 QJ11HQGhGCMYIqjUthMLHxqTEc3MVk0=
X-Proofpoint-ORIG-GUID: POWvuNKZDc82iN-1P-DncYbPHzDCKuzj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX434LCyxaQduL
 4ue4MYVLQHAL28hok81sQrNeZcYy1eQ0WHABpKKwReLeyoNGZoEtjZx8+PcG5+b6czbipEijJla
 op0JV/sV3GyDd96iZ0lFsRk80q/+WDrCl1EHJ7ZVARrKzpAEzKVMVX8j9eR/gWXCZcZzEoyQRwO
 szHUG7wyVwqcb2M0k/raLVSwFGHcZxvOgnzGBNDuPYVX6I5efUi8DAT7KenR434BPboSG1Bx/VN
 EnRw64pNSZIqo5kDymwDExSR/INGOW2ka8wRsPYd1uc492yK1zRx2GJg/LOAW/WIhjl/A+uXHeB
 8HJ3Kd7E4t9lguSUHCmU9DJnJoBYSPTivGVW0vicoYWlojpAC3ryaIgkQzWefq+cZbaNF/EAefa
 lu9cTagrC0xjEHCVVLkBwzmpYRUrv4D/Eh3hJwkQWc4yCuBHeKHJbpHvggG8EfHenWENgRlE2gZ
 a9wXjUhmFr7J4bn39aA==
X-Proofpoint-GUID: POWvuNKZDc82iN-1P-DncYbPHzDCKuzj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041

On 12/4/26 23:23, Caleb James DeLisle wrote:
> Hello all,
> 
> I haven't seen any activity on this patchset from NOV 17:
> Link: https://lore.kernel.org/linux-mips/20261117095117.173316-1-cjd@cjdns.fr/
> It seems that it still applies cleanly so I'm re-sending now. Any
> attention would be most appreciated.

There are still outstanding sashiko findings

https://sashiko.dev/#/patchset/20261204222334.1085123-1-cjd%40cjdns.fr

> 
> This timer appears on both the EcoNet EN751221 (34Kc) and on the
> EN751627 / EN7528 (1004Kc) SoCs. On the 34Kc the interrupt controller
> uses a percpu interrupt while on the others it uses an individual
> IRQ number for each CPU timer. Add support for EN751627 and EN7528.
> Add support for IRQ number for each CPU timer under the
> econet,en751627-timer compatible.
> 
> Changes since v11:
> * Update to tip/timers/core Nov 1, see base-commit.
> 
> Changes since v10:
> * Unconditionally setup clock_event_device for all possible CPUs so
> that error log will not access uninitialized data. Identified by:
> Link: https://sashiko.dev/#/patchset/20261015145331.453837-1-cjd@cjdns.fr?part=4
> 
> Changes since v9:
> * Use dynamic size irq and iomem block arrays based on DT
> * Update commit message explicating that CPU hotplug is intentionally
> not supported
> 
> Changes since v8:
> * Actually git commit changes from v7. Guys, I sincerely apologize for
> the spam.
> 
> Changes since v7:
> * Use %zd for logging with ARRAY_SIZE to avoid compiler errors if
> test-compiling on 64 bit.
> 
> Changes since v6:
> * Rebase to tip/timers/core (base-commit below)
> 
> Changes since v5:
> * Integrate patch fix refcount leak from:
> Link: https://lore.kernel.org/linux-mips/20260526184105.18962-3-grandmaster@al2klimov.de/
> * NULL econet_timer.membase after unmapping
> * NULL check dev->event_handler in case clockevents_config_and_register
>    failed to fully register.
> * v5: https://lore.kernel.org/linux-mips/20260516233943.49502-1-cjd@cjdns.fr/
> 
> Changes from v4:
> * Fixed incorrect compatible in DT schema
> * Bracing in out_irq_free if statement
> * I did not move cpuhp_setup_state past the point of no return
> * v4: https://lore.kernel.org/linux-mips/20260516215720.4160831-1-cjd@cjdns.fr
> 
> Changes from v3:
> * off-by-one in out_irq_free
> * Gracefully fail if too many address resources are provided in the DT
> * Allow fewer actual timers than num_possible_cpus, as long as they
> never start
> * v3: https://lore.kernel.org/linux-mips/20260516182648.3987792-1-cjd@cjdns.fr
> 
> v3 note:
> 
> I decided to take this patchset in a slightly different direction from
> v2. There is a certain amount of initialization that once it has run,
> it cannot be reverted in case of error. The original driver init was a
> mixture of revertible and non-revertible code which made it too easy
> for code which is designed with best practices in mind to in fact
> introduce a bug. Therefore I start by making the init process more
> legible but without any business logic changes, then fix a race
> condition by keeping IRQ disabled until after cevt is setup, then
> finally add non-percpu IRQ support.
> 
> * v2: https://lore.kernel.org/linux-mips/20260514000601.3430262-1-cjd@cjdns.fr
> 
> Changes from v1:
> * Split changes over 3 refactoring patches + main patch
> * Remove driver discussion from dt commit message
> * v1: https://lore.kernel.org/linux-mips/20260416175101.958073-1-cjd@cjdns.fr/
> 
> Caleb James DeLisle (5):
>    dt-bindings: timer: econet: Update EN751627 for multi-IRQ
>    clocksource/timer-econet-en751221: Init teardown on error if possible
>    clocksource/timer-econet-en751221: Disable IRQ until cevt registered
>    clocksource/timer-econet-en751221: Support EN751627 without percpu IRQ
>    clocksource/timer-econet-en751221: Do not use NR_CPUS for resource
>      array size
> 
>   .../bindings/timer/econet,en751221-timer.yaml |  31 ++-
>   drivers/clocksource/timer-econet-en751221.c   | 206 ++++++++++++++----
>   2 files changed, 181 insertions(+), 56 deletions(-)
> 
> 
> base-commit: 0359ecff58853a491dd0f09792fea8e87235ae06

