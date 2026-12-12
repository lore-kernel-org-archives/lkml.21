Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080280;
	b=aHVDLax0TM0eNuyEUX5/YPRpxGqI7Q5fnMqRuBppb5UHbPwu9atkO492Lr43VIgc3WQc
	 rHRoasGkq8Ck+fqlChiRk8E5uT9E5DNtVEk99JF+/rrxPZC70C1yXtc4FwG0kSpj/xTnK
	 +dK46iVpPSmbARpdFRyZU8mGH5cs6DUfNjWuvHGqgetpJSbIs35SXvrV57NkivASZe2Du
	 VuSFESSbuMdRd3472MFh1XKf6h3WbVhNHWQcujFeunHcyI7/wmXUIyzcaMVKQpFPsk+59
	 IMk0bzHO3nNS8ROuoPazFExg9lhf36SqVepaAqdrjVdzXi/Frxkg4WGIxoYN4Jv3I6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/73rhXFn8Dr1QDZm6r1q7TBN/2bInAoVfYR8n8KdNNQ=;
	b=TsfzUqygoKu6XUJxku4YrIap1lVjOPs8AC7LEjFPaBdVC5odPAcbCx7Z1dtxY+0piqEb
	 +i4PWctp9HNXTVWtUxOO9FE97P1lSp7GlBX7dnj3jkAAM3EZbbzZxzs5pBC3z288UeoCh
	 S6g8J0IHx+tkFafiuBam+VCTihiWfHtlDIenmd6NKz1u4ZztdmBLmspUIKGs294YOLHZG
	 LW7s6puNHJ+Kqn07ktj0gtheeKoH8O8tzvMqBRPjwmSXCffGMFm+xsrxeoGpqKob2vNs0
	 K/IA27tXeN7c81y3WnVny6tOGEtkvCD5RlA9eFuKzlYqeBHb7TtBdwVah7uP/2nM1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D7HJwzEn;
	arc=none smtp.remote-ip=91.218.175.176
Received: from mta0.migadu.com (out-176.mta0.migadu.com [91.218.175.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF6A606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF6A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D7HJwzEn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lSArVUzanvY0fx6BGqN7n7MTOyO0nZZUdlEaCSYnTfU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797080277; v=1; x=1797685077;
 b=D7HJwzEnnz39F/LAQfczWIQmy0fDictKKVzjAWi/kIYUY5bUMNMjBJOrjNJ1lThkB7daEWvi
 Keg6HZ/1JPChoShY7py2TJAFofsZyxPyGhi9NA4UPeAj++GlBxyRgKwNCUTIkGmLWx9URJzAboN
 tSgAOIRkjk5ga4J36X38QRnA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cedbce716799e93b;
	Sat, 12 Dec 2026 12:57:57 +0000
X-Mizu-Trace-ID: cedbce716799e93b
X-Migadu-Flow: FLOW_OUT
Message-ID: <d7084bbc-2804-457f-bc03-ba2bb1533aa1@linux.dev>
Date: Sat, 12 Dec 2026 13:57:57 +0100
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
Subject: Re: [PATCH] platform/asus: asus-wmi: Cycle platform profile on Fn+F
 (0x9d)
To: slavabirin1@yandex.ru, Corentin Chary <corentin.chary@gmail.com>,
 "Luke D. Jones" <luke@ljones.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Anton Khirnov <anton@khirnov.net>
References: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
Content-Language: en-US
From: Denis Benato <denis.benato@linux.dev>
In-Reply-To: <20261212-asus-wmi-fn-f-profile-v1-1-59460d9fc2c3@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/12/26 00:19, Slava Birin via B4 Relay wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
>
> On the ASUS Vivobook 15 M1502YA, the Fn+F fan/performance hotkey emits
> WMI event code 0x9d. Commit 3c75dc44ad11 ("platform/x86: asus-wmi: map
> more keys on ExpertBook B9") mapped 0x9d to KEY_FN_F, so pressing it
> only reports a key event without changing the platform profile.
>
> Call platform_profile_cycle() on 0x9d when the system uses
> ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO, matching how asus-wmi
> already intercepts 0x99 (KEY_PHONE) and 0xae (KEY_FN_F5; see
> commit 601eb4c8e150 ("platform/x86: asus-wmi: Modify behaviour of Fn+F5
> fan key")). Systems without Vivo thermal policy keep reporting
> KEY_FN_F.
>
> Tested on an ASUS Vivobook 15 M1502YA: Fn+F cycles platform_profile
> between quiet, balanced, and performance.
>
> The problem was diagnosed and the change drafted with the help of an AI
> coding assistant (Gemini); I reviewed and tested the result.

Hi Slava (hopefully that's your name and not lastname)

Yeah when this code was written it was written for the specific laptop
whoever wrote this had available so it's always good to see people adding
support for theirs specific model!

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
> ---
>  drivers/platform/asus/asus-wmi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
> index 552080ff5..6c5cfbb28 100644
> --- a/drivers/platform/asus/asus-wmi.c
> +++ b/drivers/platform/asus/asus-wmi.c
> @@ -69,6 +69,7 @@ module_param(fnlock_default, bool, 0444);
>  #define NOTIFY_KBD_BRTDWN		0xc5
>  #define NOTIFY_KBD_BRTTOGGLE		0xc7
>  #define NOTIFY_KBD_FBM			0x99
> +#define NOTIFY_KBD_TTP_VIVO		0x9d
>  #define NOTIFY_KBD_TTP			0xae
>  #define NOTIFY_LID_FLIP			0xfa
>  #define NOTIFY_LID_FLIP_ROG		0xbd
> @@ -4769,6 +4770,12 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
>  		return;
>  	}
>  
> +	if (code == NOTIFY_KBD_TTP_VIVO &&
> +	    asus->throttle_thermal_policy_dev == ASUS_WMI_DEVID_THROTTLE_THERMAL_POLICY_VIVO) {
> +		platform_profile_cycle();
> +		return;
> +	}
> +
>  	if (code == NOTIFY_KBD_FBM || code == NOTIFY_KBD_TTP) {
>  		if (asus->fan_boost_mode_available)
>  			fan_boost_mode_switch_next(asus);
>
> ---
> base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
> change-id: 20261212-asus-wmi-fn-f-profile-79a58cc017a0
>
> Best regards,
> --  
> Slava Birin <slavabirin1@yandex.ru>
>
>
