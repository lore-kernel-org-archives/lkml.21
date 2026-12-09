Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837192;
	b=kpz49aFgQq0Qi9hr0nqSqSUL1ICvD5cdnythSNvRfLJUjl4SVpee1xQ95j7ta9jexO6t
	 PuNtijdwKFHh60AKlQVyDgeDLBT3TIxG8j4hPYwaIE0iYvmCE6nT3xFzEsP+Fajmn24yk
	 gQ+G4gIgUoDne1zg3w9kYBARap4R5eavXUklqalYduhYQMGgc11qAsfd3kN5VHBYX6HTO
	 aSZ0f/kpuamJcFrolAbuOLFhVdMO6imXLakETb+7f1ekZEXjDgOzazK6XhTFgBEqENMNB
	 GDu/yuEkPjV/FVWj0lRASI5EjWpAFvSDIrVnPwBqYkL36tQJTMlvOgH5RWJZSS69e2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=;
	b=u5yVvZSeJRNY0yj7ebk6c7PReNrrF8Njiu7VEm/iEExNW3FjQkbv7MACldrVz2vSEqRj
	 Nxz0o2cNuaooh7owG9s9e61T8oraXCI7DrnKxAndgOfnUA8nwU1l1Vnp1ZW+Bf4N3e08X
	 yjo42tLU+ckRdVvkvptTqXUhX2F7iiVoDruG0qIOgZiaLNvhaycj3X6/k80TwrSrLvojn
	 /R2iD9q09QRJtQtDlI2NAKhfQQtsJo0VjJI+oNrHUTEcLItNGKamCVm5svT7+/9ZkZECM
	 brdL3cBnnpUy8mNoRNl7QBDYavKLFa8IyJrrMaJ2bbCAIA4hVQoVO3gqy4UDpEw3NJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PrZZ2m+t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmww+Ac+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC43E606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC43E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PrZZ2m+t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmww+Ac+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj2VG708186
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 17:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=; b=PrZZ2m+tqb3o3l/4
	AC3y6TikYR0mVhflEBBg3a+7QwK9SL/G7fSgOeYL+dtP43OkCgKIHYhWA3R3mbtp
	k0oogWR7GzJaVxUiHOzA9/YVJM7LzsIZV83/kc//PZcDf63JsGX2IzSrmLnpcR/v
	1rEi4ur7O/dyishNuRC//S/nGRgjFv+p6wkoD+ZIEPd+Q6Ppdduenv0wY1/NoWqv
	cwXCbMzV+9HIEQHCibzcatU1+STxnBRJ6/UU6XmP3a6kmelAiE5lN/7G+EkD/U7w
	If8WU+QNzGF9D1RY2vdYlKfPHtmvb1xyY2YsfEK1+gP1N9Uw+SW3m60jP2NGqme7
	HEl+BQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5919mnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 17:26:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso12257205ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796837190; x=1797441990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=;
        b=bmww+Ac+6hbKIzvYHXXPknXj5TSpwPRbooTKsrVigScb1UB7FfSRlmfQaUhbkbHcLz
         mqlBdv/IXyIV+33AmV9UYGzvvOklZwGA8g6EXqgBPdJYat83++Pnf96LFyhLl7NsEQP2
         21eZwySInGYOPD+45y90gjndGqdr6aDQPm/W2Ht+5gxf7pcAbrkwetrmS9Lgmyfa+6fE
         dPBN76ET8D0d6WFPQRtwiffNxJxKSxKOXjSe/GUc0N7ZovBunGjpBQnDK3j3Dl9XJAO5
         Ql4x7vlEcX4eTPShjywFGmr4lmtgs28iJotZK8+TEMG0vYriMKagezDe+29MP5nqn3ig
         9auQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837190; x=1797441990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZ/4nidLGgqaJ+YulqY9RExCzfw8sBANewLdtbx7rso=;
        b=UJZMcT1QLoEJKzOfJj9gtkRnljmucZYF/xJ5TdwE4cQwQD0jl0IQTV9+nlbs5aZlrr
         zhhV0iWTu09t/EksVHo8ecB409eUC0cLJEU8YVbYE1VpvmgTv084c0QQEKLeG4Xr56qa
         3LYk8g3qdfsQsIH+biHfpvAibnR2X1JwuIXIxg6JYJrYR31r32CkZKXS3hjSJhT0q+RM
         rNAoT3eO7+qnnq+R9kOF9BUnmaAY4v9ycZn63oeXd2LBkPdj6oEAKlrVisJzcahFKXY9
         V7pONt4yiRGuF06ucvd3XC99N9CSimZ4f45WgB1KcBGRdDXk9Pd1OlDVZZibfpm0gkFe
         HZBw==
X-Forwarded-Encrypted: i=1; AL+hErFqLc+1P3fF/0tUNhCsR3pmP+lE67DYzGHOaoDNNPkkn+9r9kZUnFsxgbZvbsB/zUV+diUO/SQCuk6TiJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGogOjBKkZ9v4wA9+smfSWhU14QTahn7PaNC/+a1noEb9tWn482
	JUvyx26vTPvvOzBD2ZLusO1RVrL80mUlYqD6VmJVBlmTCl5HPhUyEvKZMdQplGJrZmo3KcKUvSG
	GzcMF9rqAHE187s6jTC1unHK14RKi8YPyyd9j9PeSn3yhH5DQOSUNvlHryfZGvgyMSaW9wvI0Nk
	g=
X-Gm-Gg: AZFdTZdvfI0TI5nWHBae/oiihW2IjGc9xXBxLBbV8M6ad1/KB3PJTSt7wOH9O15Zjxi
	aXD2otDRklq9em34Le6Pg0F8rrJiwHfnFN2vmE6VLu48NaFDBAXKWjWriDU7/r7Oid3sHbZDn+z
	HvfGTglOYSUjI9vlRAgfahQSO0l9pwiU3jSE36ev4UnK3NJ3PVMefgSuL+EgSEAcsOxPiRiiB0J
	aOsJ+KiJeyBxag0zG9V7tvDVpwsXc1lCq1Pxm3quAfZg6Z9E7tzaIgqzjO5Ipxu6e3o8f2HaBaC
	Qhfiafut4OfMENZu9VJeyJoLJAp2hVXf5j/llgx72j0gaWkIRLOvTwMtbuHlDDl+wzXXEZMIK/X
	eOBOnXleAOkGDK53+/tGMupzOoWzd3e7E2hwohx2CMdtd1026RW9kWfVKST91K0/rwxqfKY6rgE
	JrZA==
X-Received: by 2002:a17:903:24c:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f42c43602fmr36528245ad.37.1796837190082;
        Wed, 09 Dec 2026 09:26:30 -0800 (PST)
X-Received: by 2002:a17:903:24c:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f42c43602fmr36528025ad.37.1796837189621;
        Wed, 09 Dec 2026 09:26:29 -0800 (PST)
Received: from [192.168.0.4] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm21056125ad.51.2026.12.09.09.26.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:26:29 -0800 (PST)
Message-ID: <db016d2b-dc77-4a73-b6e4-7f1901da1864@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 22:56:24 +0530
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
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
 <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
 <20261208-premium-faithful-dog-13ecbb@sudeepholla>
 <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261208-tested-amorphous-lemur-bbef60@sudeepholla>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 9ejwtqK-yBp9Ft86PK6_kqloJIPsmJ-b
X-Proofpoint-ORIG-GUID: 9ejwtqK-yBp9Ft86PK6_kqloJIPsmJ-b
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b198f46 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=4VoMbCqYQFeeGk6kBl4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfXyjyjeBQfc/Kp
 8FjlPzA6O8MMMEy2EhiYu6HcPaKCvtWff1z3LhWy5Gs0fNoPHrYiNoaZZLFf6Ibv9lRsPH2ZNp/
 4hiQsezMlazlBnUE1lw9Q8JlZB5CxIk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NSBTYWx0ZWRfX49zCKKPe8NO7
 ZVsCbT++7zK29TpAhq75SPSt8QlBONy6MeUE4ruU5lu/EnbwoEEa9gWm1slTSWamWKCJmUL9e7J
 v1bRYlqOJSogPbz3e9wYU0OXDIHsJrTQNXZtx6gTJTDZRWkIyQJtsKWh4dR0Rzlcxy/xetx0gde
 81966XJx+n/ZQMx7PBcfR8m5B14awwi2BuebMwEKAIS4zHNt0gl1822dt9JZU24M6cv8byZAzA+
 umnHVZHUkSOfLUpMbPH/wULfduSlxArR+krddlswEbkE/PKsUC59UP9AsyUlu/q8pL2gs7tASij
 37yg6oKTA9e3fdAhn9FjMv/vXmoiyCDCCn3wXyLr1/4IKPjjigh3UszEiOasJVER0GEPiZJOrvu
 JBe3p0OSa4NZ8WZIktHL5NsqLzy23pXQqUPVj7FM0EAsVrir8bDS2XmPD2Z2H6WS7yu3ePKelGP
 nBXlBcD5vm5YgOPb2Fw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090065

On 08-12-2026 15:35, Sudeep Holla wrote:
> On Tue, Dec 08, 2026 at 09:53:38AM +0000, Sudeep Holla wrote:
>> On Tue, Dec 08, 2026 at 02:02:19AM +0530, Kuldeep Singh wrote:
>>> On 22-04-2026 16:31, Marc Zyngier wrote:
>>>> On Sun, 12 Apr 2026 18:04:36 +0100,
>>>> Sudeep Holla <sudeep.holla@kernel.org> wrote:
>>>>>
>>>>> Hi all,
>>>>>
>>>>> This series wires FF-A notification interrupts up through DT using the
>>>>> standard interrupts property on the arm,ffa node and adds the
>>>>> required GICv3 and binding support for secure-donated non-secure SGIs.
>>>>>
>>>>> This has been long pending after the discussions here[1][2]. I have been
>>>>> waiting for some ACPI story to shape up for almost an year now, but no
>>>>> progress there. So posting this for now to start discussion on the approach
>>>>> taken here instead of waiting for another year to sort out ACPI 😉.
>>>>>
>>>>> It:
>>>>>
>>>>> - documents secure-donated NS SGIs in the GIC DT binding
>>>>> - teaches the GICv3 driver to accept and map those SGIs
>>>>> - adds a DT binding for the arm,ffa firmware node
>>>>> - updates the FF-A driver to use the arm,ffa node interrupt instead of
>>>>>   synthesizing its own GIC mapping
>>>>> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
>>>>>
>>>>> The FF-A DT lookup expects a single interrupt entry, verifies that it is
>>>>> a per-CPU interrupt via the reported affinity mask, and cross-checks the
>>>>> resolved Linux IRQ hwirq against the interrupt ID returned by
>>>>> FFA_FEATURES.
>>>
>>> I would like to reinitiate this discussion on supporting FFA
>>> notification atleast on the Qualcomm platforms where this feature is
>>> prerequisite for multiple upcoming features like qcomtee doorbell etc.
>>>
>>>>
>>>> I haven't looked at this in any detail, but these are the additional
>>>> issues someone needs to address:
>>>>
>>>> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>>>>   brave new world, so FFA needs to find new ways to signal interrupts.
>>>
>>> There are atleast few Qualcomm platforms which are implementing GIC v3.
>>>
>>>>
>>>> - FFA doesn't necessarily live in secure world, and could be
>>>>   implemented by a hypervisor. In the context of a single security
>>>>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>>>>   there is absolutely nothing to donate, and this doesn't work. FFA
>>>>   also needs fixing here.
>>>>
>>>> - All of the above should work with the other firmware description
>>>>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>>>>   on these machines? If not, it should be made explicit.
>>>>
>>>> Overall, it only indicates that FFA should behave as a device, and
>>>> use interrupts that are valid for a device.
>>> Any recommendation to proceed?
>>> I am willing to pursue this effort further.
>>>
>>
>> I did post GICv3 DT part[1] and ACPI needs to be addressed as well which is
>> in progress.
>>
> 
> Sorry, my bad I pointed back to the same thread, I assumed it was much older
> thread.
> 

Thanks for following up. As there was no communication on this series so
I thought the thread became abandoned ;)
It's better if you can continue.

For the series, seems Marc argument is to have generic infra to signal
interrupt rather than focusing mainly on Gic v3 based SGI donation.

Instead of SGI donation, a target with a reserved interrupt number(be
SGI or PPI) be read by arm-ffa driver and can do
platform_get_irq_optional + devm_request_irq?

This makes more generic across Gic v5 and Gic v3 both?
Or do you have other plans in mind?

-- 
Regards
Kuldeep

