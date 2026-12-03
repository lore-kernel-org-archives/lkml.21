Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314281;
	b=MJYmdFXUIED8SmW7Ka4W/LDWD5b+/EvhHJc6AhOh6/p4NtwEUYqKE7LZu9FTEXYj84fz
	 CH6n+H75crlGHanyGkSeJy3QbXrjGsHhIcwbEJicn2u6WqzEkGVCaotDqaIR2KHtWUrmI
	 nqmJmge5AivMmw27GKIGTA0ykWP2GRNJFQMOG86zm70j6SVlCgt044QJ80F6swNmhsFPc
	 8coqehjf6W86/q3uIX+H0GDCjSVguMjrLiKqUnMgyIcNcRnTeNG8LEtR1/4J1tyjXbUug
	 wnDCIoscBzwTjivmnXOYQ3+jkXfnV9+HBmG9rcEQoX8w4TEGjiD7mNu/RRFAQTJAKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314281;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uaOh/37/2dZogWf2n/ToE7GHGfJ4Zlwi4bEF4HziW/w=;
	b=k1ftpuOMxRyyGPMWbgOo+V+GDusvY7uX1v/Zr97soQK/uvCxUuHcX/bhoKDPNTn49bHZ
	 D3fzu6gB374aV0d4iejadWn8hHHj6oJNn4ZvtFR5S2uoqFUZRy1gNi+X+WT9aBB/yWbfj
	 hdKQQfj5PUhuEVmGuseI8TwrqHE8F+IaqlqiIdsBl+SGQBvV7TXlJ+k2ZvbGUkB0wVaKh
	 NTMkbQbo8b8VGvtPlbk6HGrbbmKM4yblhOFqrZbdGsS5v0IAEOBbYhBOe2Mg0uY0uHZeW
	 SHkSZEF2lZF63WEmWt/WUx9d1lTG0EDUBnHPNCe/Z8LKU6vvp9/IkhnsU9fbqDO5fTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Ib8oSX8K;
	arc=none smtp.remote-ip=91.218.175.150
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F5C606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Ib8oSX8K
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/Ci4qaFX2oEkARry1MHxSMt1NDozLAoajPJLWVsQkEY=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796314277; v=1; x=1796919077;
 b=Ib8oSX8KXtkmo2xGx36ANK5I9UpzYAbEX5qiBXpzAEpjAYyCkff+ocq6Lr4L3sfeLVzLxHs6
 varY5pPOQF396n1gmBayeu66PtnCwqMKjA4riVGWju0hcTCarW2+IagxdXWZGVUBBCOe4AMWvpf
 UidkqSQ+Hn8WOqpQkDlk5W/W8pyCZ65YtDfYkGXXcaYgmp3PldgO4VJ1jY7Krydrxv9hnpXobbX
 RO/kOg0o/vekurEtTN9oWUWnwCSBXv+1kk4IoLOibpbJqWwLNDLpIhAW501f0KkV2daO7/+1JrN
 Xkh1LgGG3+HPNPs32UAQiFyUOqHAH0JMHxDFsDrkr0/HQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5a72d8d72f7c0bba;
	Thu, 03 Dec 2026 16:11:16 +0000
X-Mizu-Trace-ID: 5a72d8d72f7c0bba
X-Migadu-Flow: FLOW_OUT
Date: Thu, 03 Dec 2026 13:11:05 -0300
From: Val Packett <val@packett.cool>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
CC: =?ISO-8859-1?Q?Barnab=E1s_Cz=E9m=E1n?= <barnabas.czeman@mainlining.org>,
 Michael McAllister <me@michaelmcallister.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_6/6=5D_arm64=3A_dts=3A_qcom=3A_sm6?=
 =?US-ASCII?Q?115=3A_Add_Motorola_Moto_G9_Power_=28cebu=29?=
User-Agent: Thunderbird for Android
In-Reply-To: <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
References: <20261109221453.658316-1-val@packett.cool> <20261109221453.658316-7-val@packett.cool> <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
Message-ID: <3BD05BDF-5985-4A7F-A7B2-3EB1B5244BE0@packett.cool>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



El 3 de diciembre de 2026 10:52:28=E2=80=AFa=2E=C2=A0m=2E ART, Konrad Dybc=
io <konrad=2Edybcio@oss=2Equalcomm=2Ecom> escribi=C3=B3:
>On 11/9/26 11:14 PM, Val Packett wrote:
>> Add a device tree for the Moto G9 Power with the Tianma display panel
>> based on the Novatek NT36525B DDIC=2E The panel driver will be added
>> and enabled here in separate commits=2E
>>=20
>> Signed-off-by: Val Packett <val@packett=2Ecool>
>> ---
>[=2E=2E=2E]
>
>> +&i2c1 {
>> +	/* awinic,aw99703 backlight @ 36 */
>
>I have no idea if that helps whatshowever but I see there's a
>aw9970*6*=2Ec
>
>Konrad

No, but it works with the submitted but not landed yet series:

<https://lore=2Ekernel=2Eorg/all/CACi=3DOv4qxW_HmgcjRJLg3SWGKd2S+3rcevjpp8=
ELf6z7RBP3qw@mail=2Egmail=2Ecom/>

Apparently there are *two* now, even:

<https://lore=2Ekernel=2Eorg/all/20261202-bl-aw99703-upstr-v2-2-cc41570c04=
04@kemnade=2Einfo/>

Would be nice if any of these landed soon, I could send a v2 with backligh=
t then=2E=2E

Thanks,
~val
