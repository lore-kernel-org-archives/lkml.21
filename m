Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506026;
	b=PsFa6qqB+hx3YsqbuBlGfS08yrlU43qJAa393A64FCpW3b81Ye5shinLWpEbwXiYEAAu
	 /Y3pOrmjsjdckGgABPhzhyZmfrCMMNAY7mfnvT1sOlK4uGZVirHr3BwLnPg9X5T+hJS0m
	 pByYZ+VHLIQBuRTXWvXbZwQl0sa/3wZtrwoIBIgbRiZRj6oGHrNFBU9u/two/Yse1s9sY
	 aFj9DGFRDoL3RDdrRzBgz5AOsdiE1/KzCczYShpcdVwjIn0SF8i4/12sbFH2esqsCsdc6
	 wvREh2dlezNUHPP92lbSuYzMSlkDnhCaFgxyZl/CgmV+xCi2KYXKg3LMh/pr8/3Pv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
	b=vWx8kJnQL4kTG+4kPZWLU9mtyGOJHHsP0I2Mx0/up37vzDQPzf+P9Akka8CaDsAM6IOd
	 raJCSsjjTTIWbzTFrAFCj/0TyVDSV21ekLPeS1RrkKkHol7VIUeXk7DphDpdcDzuiH7n8
	 UMFY9AyzNyInij1zU63Zu2HA2P4A1v4Wxk9B67eFXUdv09X6Q7i6q/7Ec5L/oojFBEOqL
	 apqVLKvJdljouU/58PSUNhWZIgaE8QXTvdTdSjCMOeMUEXFCMF6Jy1exvi8HMclnkB/p/
	 bXyOexmatbzVVWWJNCBlmfo9skfsIyTG2d2SPlwoAkonEIisWn9lzE9+0DnGSOJ9vEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT4thnEh;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FD1606A690
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FD1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT4thnEh
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so443202e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506025; x=1798110825; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=oT4thnEhKFX6o+dkY8EP5K7ieJhK+iq520TRQ8XBGRxhAmqQL/dSsdgL4iVYJbGTqY
         REytS1muXT1pFVAT2VqmRRj0fOh9FI+qFF/+hyz5+BIURB9E9fDn4cE1EcNl6Y4iMXsZ
         h5FDeZIxhYd85kTl+TzAPC04VkbJw428DXom4r+ovOpx7Btb2bdPj6i+YYD6488XHShV
         kYkNfDfF2+2jxupCQyMcV+7EWEtYpLVC8Om96NAEnEM3un2Ey82fLsyiZysUPyjM1pQX
         tTYDeeo7fCGl02xowHwtbfJ5kcpSQOd1e+6MZ0Uz5Q57ZpTeIveQbkQppQ0HwRZ+1qip
         jI0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506025; x=1798110825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3p5JNfZzd4yPlZZlO02yC218Do6N/ot4b2yszrbbhKI=;
        b=RGaPK5dShonXqXjFxdEGUw5uvtxdHOvqgvUwvKWNlfsn8Uk7qnoBdsUshLRFI+pIY0
         Vz9Zg7/FzpbiHMO6hrMlJsCkIG2vY7l0iZAiWyWAw05jOFBc7ALNLo1nmb2OTIdSK8un
         5UXWCfcX2oIjc6lrDELLuEzRmJLovHLqE05INuhEK7EaOS2VRRCe9NkBSY1yjxVRp21s
         +HQTZieDAZnC+be/jAyDpTghmPHC5vi2Inq5w3uP7kK0dPsJWpLS88Z+keeo6d3EqEXq
         LWJzRqpJH72QN5p9801h5QXJzS3ynLFs380Bdo07m24CkrA9d0Rh/5FH8w6h17hxgcf/
         S+ug==
X-Forwarded-Encrypted: i=1; AL+hErEtrWXIIkw5wfQ90VPv8ygx3eHuGKVwzcE/RHswaPydqJE2nlS2ROqyGPDrYLoZOBdUn0eYiXD5WGkB2U0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdEVv0zRvvay7s1NE24Wlx0dwMqGuTCDZf6lVfMY7m5V6DnwKk
	J3mryjzBc0odH/jh8m7mlx3wnUK7PX/RCWmjsQy+hVW/dK8KgLpPJOxn
X-Gm-Gg: AZFdTZeWmEsdV8GoXczbPrhJLZsGfSwRl2aE/q6+SNpz/TNC3mIwpL/ZyoleC8kv5LB
	DN0rAUSYdE6TCkOytcWp4Mn+5ALfLuV4USY0J7jR9vBemjK+xYPbDblNtaJtIBNNmvOSd5rpPFx
	hewBEv0q2zFILe16UW08bHu26Ou+Iz2s/MByxiy10XIiBdAG8AHd7+KhebpJoKpuiyFGC6zXptw
	8QQOlv/7Z93vj+hKECZGhuXCSrJEyTGZYWmblYp4AFWIeG1JszMGg3RsSWQvPKRN3okz1R51JuQ
	+zUnCNTjCOG2tLkeXEqLQiX3su6n9f2PJeCSyoj0nnzPCV8HQjtKBC6y2xLjIMpLpAtIjyNUEV3
	A7E/aC/mMJ9nTMJ5U+pJpDcOj2jtetm7N5MI1AKg7Qm67BTWdEB5E4sPMxZsLy/Jm2AVyNrfgoP
	IWpd9WyhbRmxZxGcXHDn0fOb0NQ8Ww1oaXUd39fyr0vBgtDzRRSrzij91tfxPyAzx3wrQ6tS0PC
	dPtzoTn7uvwxig1U8C++mrE3AgqBhVMm2yhYYt3s4rd9HUV9GU6324acw4NbUdS7BLfvPhwxeI3
	5doIG9JbIbNEH4YzauJrRj0c8c41Jc2SDVmIWsLsX8CDo73mHJ2o84HSN1UuABOLOptkssv+smk
	/ncXI9x7h6Z/23tcBEjOEmcSRGXMeJgmPL1g2GfnmkaRLVIgfZ//SGTKXHuvwmdPwieXD+e/noD
	/zAcl0VikCD9Tpp11+V+UB0pdi1jRH43aW4tgE1lQHRRnShvBjnZ0bpCv2uXJs0m137430GXKTo
	XmYRjmjDwy9knED5+Kv/e4ZVnnoqtk4TA==
X-Received: by 2002:a05:6512:3454:b0:5bf:b6e9:7d58 with SMTP id 2adb3069b0e04-5c55af2ba03mr266387e87.46.1797506024491;
        Thu, 17 Dec 2026 03:13:44 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4f3sm1707828e87.72.2026.12.17.03.13.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:13:43 -0800 (PST)
Message-ID: <70e8f487-ac2d-4704-ab2e-4ecc5ae07b93@gmail.com>
Date: Thu, 17 Dec 2026 12:13:42 +0100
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
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>,
 Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
 Christian Brauner <brauner@kernel.org>, syzbot <syzbot@kernel.org>,
 linux-usb@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot@lists.linux.dev
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
 <20261217100828.64336-1-krystianmkaniewski@gmail.com>
 <2026121714-directory-doing-5370@gregkh>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <2026121714-directory-doing-5370@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 11:31, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 11:08:28AM +0100, Krystian Kaniewski wrote:
>> Hi,
>>
>> I reviewed and tested this version. Adding Neill, who maintains the
>> gadget code now, and Christian and linux-fsdevel for the VFS side.
> 
> There is no context here at all, sorry.  Please always properly quote
> your emails, and don't use a LLM to write them :(
You're right, and I'm sorry.

I'm still fairly new to communication on the kernel mailing lists.
English is not my first language, so I use AI mainly to help me improve
wording, grammar, and clarity. I also failed to quote the relevant
context when adding new recipients.

I understand the problem. I will make sure future replies include the
relevant quoted context

Thanks,
Krystian
