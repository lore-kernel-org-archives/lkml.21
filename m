Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682761;
	b=roxUkLirRxNPswHgT8ITehqkLAeffJ96uCpVaRBc0DhO6kWVpqeDV8Pfm2fbfkGUIc5J
	 yXeKVmn70D8lDQ0xvf6Syl/Kzp5DBh+EFOdHwiO2Ksp6Kv6lXvSpbyXHLIoHwS/pQa3y3
	 nw6ajrT6k+hzBuisY8tdloTvesATnwYbpoAJ3ebqJskZUdnD8Kp2x5/YlKbmBfwgHyqEb
	 R+qfWvtKen0/37yLmMoRclhDD2xnxNcj4/VEmEodwJHPLXdQm5yQtc4nWFiRNXwgQKe6Q
	 H+yvYs8UNYGuhEVrYVxWnHnJ0UTnemjkUCv3ryFxkXZoM0vVwTNZSH8XawxphgBP3AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682761;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=4XqTlia8Xj9Hdsikh8Kou4pzJo+TcJwpxwcIHJxoNTI=;
	b=ZWwVKNqtmH9cQyTpAf+QHocM2RQoC4GtdFNlJ11Mx3pYPnTyjG0TS6FFDjD3rwjcuzsX
	 E6jIYV5klO/DSaK92bLUbZrAq0VRTRffvm0+Z8ICH53YI/BmG50Biqc/tshSJNBiQoUoB
	 LuIgMPD19KEUSaS46WaZG1B41ltn7H4jPN+NQKyk9yYrE/fgIp9a+tvhgCHVqzZzYG0GN
	 lq/LrCRMf5ULs0MsjHC2N0rsv0o/tC0MlMWjVcPpC10rmKMk963w+oMuUwe5ihIMRK8XM
	 l7a2CdNKjruUiWokPp58rpXLf6rqweyLz1Jwd8n1Wp1OhmeFr4T3LVV0t4wazUHpqIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SCojlZNX;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F13606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F13606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=SCojlZNX
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cded3aee68bso163922a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:32:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682760; x=1797287560;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4XqTlia8Xj9Hdsikh8Kou4pzJo+TcJwpxwcIHJxoNTI=;
        b=oap/XxbpYZrAGskYtzxxZuoXMfX9c+KbELO7a9B4KMfz7QsJGsmI0L9IT4zX0gHpu/
         kbsyoPY4Ocfrc4EP6yDbim/wTIhUbg6VUhvaaBqkrEbkoimgi5lv+AziR0Ei5KkalHe2
         kdwiEJo9lph/OvNsUKzgACbD6poO3smdcQL/DEghEJ8mXeNs2AYfItdx8OWIb8d5AVaa
         4ZjTaIq012WO190Wpm3GyJYnHViJ+w445JhR/XsQENP3TD7tNkPbfNAItUrCrSeoO0Nq
         YeOn25f/RDkSD4pQ7iw+YZE+4irCJ641toxbWLowXo6Ebj65M04DbLKQOfZCoaf5Xpto
         g6Lg==
X-Forwarded-Encrypted: i=1; AL+hErFlEWxI8ig2bkIQ1AlHXGm9UGTN64dPLQdzYu+uqn6+78hLivqsElLaWwparf2WzDFiT/vb6c8ALQSJ850=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyBMptddc1bA5B2nYFxA3nqgVA0KW+fKnrhuWEKV1kmFepBuqB
	5mqQFI+CWvze56NUi1/9mNodpUFu/fR3xkseiMcCyXlW2PyitT71dY42IbHxzB7MzDH6HgMFqXR
	YF7bhaPN4sLlxnxecAGx/f573+QWH00vhzFCU/SjPV7aFB5GJUPdL+OIDj5o9snAwnC471EZEe4
	EXUMv72c5hyZri4j5P2HkGS1FqILKG08G3Yxu4H7JdqWZugFpqj8zp9UYQukDTd8BrfwSRs8SxI
	p9AY4f1IcQeDDaMzHW8WEhp
X-Gm-Gg: AZFdTZc6662figU0yW6KX718fX82QQ5RzV5Qq4oXHGt2Z261Cx2sMb21N4paAzsjYAh
	xhvnOOPbzKQ3SJyBc+kZGEtyVhY8JEmRJLfZ7YG8nGwnyZkNoqt4o2qh5uwOc+yEp2+CAN8IckX
	8/1Y6toYGu5/7Epe58n/o29DOVFwzUdfkVYM2wMWpQtCim2Ik667b1q/Y7qQ4BXYzwoV/IkYjfT
	PlOehrb5mBn8UlaTtAvxForAs50Ic82XaE55M40EyDKNIlRZxNfjbg3zQdCSEPMM8S3jFBa61rJ
	5iV4jeQIuaf9OueLs1E4fVZZbsQhnFlpszuV0gpiOVqx1TmJQZK4i2/f1J3fuEz1+ZCawp9vKae
	MR/0djwmqeEsvspd4nBB33GlRnfddWcRurntngjLIDL3EjeWRpgIVXvQPGo8irgvhxkI9F/v82b
	cH1C5bYJMGFjQq7/yp3o4V9f7XPufO9F5DDomJDBsW8t8=
X-Received: by 2002:a17:90b:5244:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b84bd2f77dmr447877a91.14.1796682760410;
        Mon, 07 Dec 2026 14:32:40 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f8435d8sm89683a91.3.2026.12.07.14.32.39
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:32:40 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so175937b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796682759; x=1797287559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XqTlia8Xj9Hdsikh8Kou4pzJo+TcJwpxwcIHJxoNTI=;
        b=SCojlZNXNhuOnj6ls8yDkxk4NoCDdm4hEd34aV+VuL/Dl5lsTljwHeFC2Bj8W/Hr1b
         GHfEhVel9y4qX2txHvxCRrtX0a35aAKYYfiZIGiYaK+K9FLEPE+Qn5q1RCMNnwR747I8
         T/WTxtes+AHuQBKreoPBnEYtJ3CFvGEAZ5Ai0=
X-Forwarded-Encrypted: i=1; AL+hErHRkKnyAlrW5TFQj9eF2uwWC/afCDFz9SlYvQw+0IcsSpd5mNyrB2HCyhEIWxLGlw8ANmzGeTjkJ3yLMkU=@vger.kernel.org
X-Received: by 2002:a17:90b:4d05:b0:3ae:3b3d:c617 with SMTP id 98e67ed59e1d1-3b84bd66e51mr521422a91.29.1796682758715;
        Mon, 07 Dec 2026 14:32:38 -0800 (PST)
X-Received: by 2002:a17:90b:4d05:b0:3ae:3b3d:c617 with SMTP id 98e67ed59e1d1-3b84bd66e51mr521413a91.29.1796682758176;
        Mon, 07 Dec 2026 14:32:38 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54115sm1059428a91.14.2026.12.07.14.32.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:32:37 -0800 (PST)
Message-ID: <4184e088-dc16-467d-a919-aae2c5e7ea2e@broadcom.com>
Date: Mon, 7 Dec 2026 14:32:36 -0800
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
Subject: Re: [PATCH net-next 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP
 port
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-4-wafgo01@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261207221352.64396-4-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/7/26 14:13, Wadim Mueller wrote:
> The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
> Advertise 2500base-x for it and force the 2000M speed bit like the
> vendor driver does.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
