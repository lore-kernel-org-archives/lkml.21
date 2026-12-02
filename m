Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187654;
	b=h19OMd0zkcO+HuR+FXVa7tzL24CKAIhEm6T/oe6BClaXAg3OsCziga5JCIhZLCSo+YnI
	 z2r4XmwuLmEo1IUlb3Q8vMaBocaGW43BCFi8VuCjswjCqRaJr/9ooeeyNNlOGnGfKjRgW
	 a27edTvzZ+t/ZZzO/8tTDj3a+Azim0Ltz/qaRKbFdGLBcm0uMC7psmFxnIfTSSiqbM7PO
	 ltZz2sSBQ2HO/u+MraA1wxzgS3zSa9YzmCDHsvzZvJchAe15HwZRWHN/8TxXrWopOJgsF
	 625eBFNpv3kO1sfhzuUbheLxDWaiUjAE1YJ8Za+4Dx/zLCoij3JiHyyXIHlkSCpbxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187654;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=BTAkkqAlKBQZJtgHV4OeHhd/Z9MOQASMac6xiOp2XHk=;
	b=OSZsytK+20ArY1diQRkjY+QTkuRDdOMPHkUgkSZnrvx7ZUjmQmsu1ry8KrysrocQHIB2
	 Q2FPnOPW2DL55ZCzujisMejkic1K5bhb1dmLCIZblZa11OnH7Ba+bvogvihyvcYCzY6NL
	 7RD7nzI37Dlk9QIFMXmdssoEitU3onTO7ygpE3HqfQGTa4tMTapDl6jf8K3dP56qK70vQ
	 3oqL4kDDVRYw9hgQBiwG7Rz/OUye7SJlY2RxCOJM2OhwS1cHRaG09iu2lewtfSlxgKkeV
	 jc2m3q5wpTqwEyApVK5LNu5xblnPnN8uSt8Y/8s2whnnufRWbc+oNyHwU5BI99EDWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="fJ/co3ze";
	arc=none smtp.remote-ip=209.85.160.227
Received: from mail-qt1-f227.google.com (mail-qt1-f227.google.com [209.85.160.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17517606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=fJ/co3ze
Received: by mail-qt1-f227.google.com with SMTP id d75a77b69052e-537548b811aso100651391cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:00:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187653; x=1796792453;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BTAkkqAlKBQZJtgHV4OeHhd/Z9MOQASMac6xiOp2XHk=;
        b=NFHmAi70mJwqRg69RY2OykfA9FhBGsjpytrrh7MmFolbMHIRdzimpvoGnkb2b4Jqe5
         tsi9M9cHCMH2j/GXU92j14JB5m8bqq3pXAZ4jDmdlGljHMwlvxrhCdlYW/ITVzq6ab8v
         4/k7y/pKTsPp5hXmLqr1k/mrZN5/NKkWelh3h9ux4bdnskPiH438GYa+hFyN09t6OaHj
         HChJgTlwvSF2Trnkaxhb+5UDWEQ4oLzSaVEmIXxSJxsRdYffzgXMcmScmEmyv8K1tqLv
         aE8zWb4f4P8vRYIP/BQFGtVdGdihpJ5eDLb9VC9O5dqK3icwiqVkmG7LRdoNH3t5Iu1L
         Uetg==
X-Forwarded-Encrypted: i=1; AL+hErH0ck97pdT/ciYLfKBDLUCxBrdDssISRyY2gWibCgiDoXnXZIEn1FCFMBR0Ukx+WDFYKBpqRgDmIauEuxg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PBebSWqOnlGu22kbUCdocq1rjNsEIKlTbMMflKQ/JJ/YphCge
	s9KdBhQA8Abb1OpV+h3rCy7Cyjx6zdoTvdE8I1qmv+sCVE6w9DRbGZV8CSkgAabjHNsroDICzIS
	lTuO46OHwO3dIa/yBgnY1EaKLpD9TD8nYi5ZNNHnydTGUs1ucio1Q8CWF2ZS6dTGKTuow5lb2bC
	RnWqooZu0HIeqwABuUH8cPv8QDYUKGyDU5W/CC0quzsfXnD6YrnCBbSA4e7Dfu1lzqkq6STWaG0
	r4xJzg5WXnpxxEnX6dNv2Ju
X-Gm-Gg: AZFdTZfLbribdOcr1lE3+2VKGdegiw1nmBHIyOVAvm0/AhGNbs50zKo5UX9Asc6WtnU
	/3jIJl9ExGJiQuX1IaCcHlhs31GjcV9lp4e94EmIBqlE3SLZPh79aqEMLJemb36vzmWNNIvIPVh
	BwGIW+yVnWZi0WpOunR814xG1Aa2gw+/7GgJCWM2M3+GX0nMaAGg3oXH8X86IJ5RltgocLuXkER
	3hDkfakhExFeiExvoNGPlUi2GmcVgut98feF2hkOptHc2WHQCbbEUKWAVNfll1jhqD5BKazYiqs
	xwac8TZIHaCEtWnPBFUDZR30NxHOa832rSM5UTr5qBGnXa2XVAqhSjqkn3fzMjEQFHM32ntuwzR
	+Qp27ITvJ3KFxQwuQEtuRQmIzt45gmmltY9JoV7H94IhVHYh+QLeK1Np45+boX5FW9P47UiwZiG
	RaLLSE4M+rOdpyXkOh7TtyUVTa7QqeQp6mbgwKPK+B
X-Received: by 2002:ac8:690c:0:b0:55c:b10f:4c25 with SMTP id d75a77b69052e-55d769b927dmr751135901cf.21.1796187652844;
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id d75a77b69052e-55d788a039csm2105031cf.56.2026.12.01.21.00.52
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so9417783eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187651; x=1796792451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BTAkkqAlKBQZJtgHV4OeHhd/Z9MOQASMac6xiOp2XHk=;
        b=fJ/co3zez0czSYaEI4iGdII2jTsKtqOU6wi8NlOlHBTc+M1GxrWvvh0PgGPNu1ol1E
         F5psbJZOLaaERcq7YNwZ8G4eRN+PZ+gAbARpjSWHfY/zHIYZ6rVLxPPW9/Pz/HU6bje4
         lm7pk+c0L6dltfgTIdWBNkAKtkRoOd8wmheoQ=
X-Forwarded-Encrypted: i=1; AL+hErFwvcbuaukVND6V7rMecuKB93xyEVcMdYrdf7ZX1C+Zpa4+BIGRUD1dLf5NInlai0RYWpsmI+7C9Bwxv1U=@vger.kernel.org
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37583770eec.3.1796187651039;
        Tue, 01 Dec 2026 21:00:51 -0800 (PST)
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37583724eec.3.1796187650074;
        Tue, 01 Dec 2026 21:00:50 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm2590988eec.24.2026.12.01.21.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:00:49 -0800 (PST)
Message-ID: <14732f86-5c69-46fc-a6a0-bbf7a333e98f@broadcom.com>
Date: Tue, 1 Dec 2026 21:00:47 -0800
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
Subject: Re: [PATCH] ARM: bcm2835: make RPCSEC_GSS_KRB5 modular
To: artem122novak@gmail.com, linux@armlinux.org.uk
Cc: ray.jui@broadcom.com, scott.branden@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, linux-arm-kernel@lists.infradead.org,
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261124023335.170889-1-artem122novak@gmail.com>
Content-Language: en-US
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
In-Reply-To: <20261124023335.170889-1-artem122novak@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 11/23/2026 6:33 PM, artem122novak@gmail.com wrote:
> From: Artem Novak <artem122novak@gmail.com>
> 
> Enable RPCSEC_GSS Kerberos authentication as a loadable module in
> the BCM2835 defconfig.
> 
> This allows the SunRPC GSS authentication framework and Kerberos
> 5 support to be loaded when needed, rather than being built into
> the kernel.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

Applied, thanks!
-- 
Florian

