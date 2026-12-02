Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254648;
	b=vkLNhrxWMJX2cOTWfTm4wh7YnO/0LJ4CdIv881NTXpPMykl7HsErURaNlcJJE0n9VTnH
	 OKjEY1kEV8vAR0q8ge3bos3MtMcNzgUnqqtCGXoCJyDN1OxLAZFA/1aPUJTExYUTvrQDx
	 OWQitO1UGcLUPzyxj5jJP3zqtUqgi6ckkhKiuQsf0vZQDtJUvDo4MI5i4wSwCOFFpZs7/
	 hvVaRp/kkh1j2/PtkwpMJ3ecX2M9XQqNhbUF0TAq3SjOxBSXs7Q7AakE8SnECHP1gRtmw
	 pSzPQw0AWGsTtJwIUBigFpvP0GjjFKvz5E5bLbF3MikLQq80ce1oQXSuPMolIFAUrXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254648;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
	b=URx344GfQUVcUP4fUyg+X6q+bNao1ozaUx0ocVqVBVCjjGRFtWgIf9H/mXUl0M2tWlKe
	 4y9LcehmuJT1+IozfbCVrmeqObguD/pNua2Z62O7yk8LtmuzjP6G3Y2YxVm5um7tQXSnK
	 iGN5Efy65XFoo4B+tbOrgiz1yGHugZMZhq00PalLjxwvXupznQ4OOAl6IrcwptksMLIYg
	 GjdA8S4WL+nb6/mYup2t/BKoyg1zPZ7MhBP9A4Tks3vPHZow+HjnBi/iBf9mxiKs8qz4D
	 F5MeI7XBx0WU0MhUqpgLo0ETRfzyqgYFRuZPOJuoNsmSYhQLSjJpfKt5EzyVDRJhUoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XVd5zNAy;
	arc=none smtp.remote-ip=74.125.82.97
Received: from mail-dl1-f97.google.com (mail-dl1-f97.google.com [74.125.82.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEDA606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=XVd5zNAy
Received: by mail-dl1-f97.google.com with SMTP id a92af1059eb24-14394530ec6so9669182c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:37:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254647; x=1796859447;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
        b=mmG4g56iUh9xR4iZIAv3xfmG2i8ptngmXTqc4xaXJ+CKAktaDWv14uYBrLkTb/Yvbf
         fGhGNgtKLNi63b6iyonIV6XU8vDrUyNrGtRIbfohZmnEcFu5vj1qiaBfFzDMNs4OIflk
         fqCo1Lc+VnsV4SZV09gANMrYSXYYE2zw5ri30dJH8LsYu/QR3ryGSWSMuCjZdxaeD/FR
         fLu1gtOFuDt4myY8op40slFo6mv7L+G5leYr9QpVNnsckLGh2ALzS/rdnfvjKX6W6+30
         SdyaHI1A/VdOKWKPSTFkYNrAiVjxJYvc81rWLSJzC9E2EmmoDYApttyfHsQ88OIKz/Gn
         ArDQ==
X-Forwarded-Encrypted: i=1; AL+hErH19GSDf+S5Kj8FSA7pf4B6zZUtDeL1yexOOSHXZmkOfQbTmvuH2sFewWPhjlh4ucWjeJcZ+LCJ3l1N3X0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pk5TpeIL8AlAnDT5Ge/lXExEPBo8hK45y5yOnK8g97Yv/i21l
	MNFId0sc6fOt5FxK7SwnHeqOmb6Pd0Dprqmol/pBshUiaCoQurMmptM1/3u+hD3bCMWrw7HPjCo
	PZmq2bWEg/vhp4sHQ5Z3y1gIksbulgV2sc/ft+YltOIXMJToNvNqHHx2EkxhszZY//5D82s6kqj
	ydT+zwTsNCYuzfZa6Qoo/MHw+sQdbo5thHbcFOjQBRLZ4+eQZ/RJqVXC80IoUsqbPFqA546Zp8S
	QMZMQ16K/tACWFvl1R4N/D3
X-Gm-Gg: AZFdTZcZEMZqpI/LmMKYFg5pAXD9a/HVCSCwjxKyDbc1nEJ0OMk99qtZXKIjdMriTf9
	Hj0IsOERCp6FKAnjB1hDXekYR2iDkwy2QYNYQZBbjHg24hzKcNaijSCakqzSoIjdSEJpQmSrp6F
	EYMdI9SI4mvqUFznYCgOu32yotvX6pnF7GIZSrxWe7oD/kwQPsfoaaEbbvFyb0TMaXJAEOxNnJp
	zUg+3/icu590aoJt2sIR2+4bjx0QjWRQw9RqaitsPdgd02FLQCSlYL1ugkm3AFrmIrYAudAnRmz
	e/Qw80YA0a+ijZZ+lM9BwZCuqm24AfGYaLBViCZIT1L5/2wIxwOirnORAPVM7lXuUM+3wfURhre
	1nVvjNioOepo4SsE+b59sN/Nakbqab37/gH9EsKO37OAjKHlD8yckiZEIX6FXz9N+c4HPL6ZsSZ
	ywV8hcBV9vOy384f3UYC8iiHIjs/2iJLtB9O2mKsSt+f4=
X-Received: by 2002:a05:7301:46a3:b0:369:faa2:1fb2 with SMTP id 5a478bee46e88-3856f65ada3mr41923528eec.8.1796254646794;
        Wed, 02 Dec 2026 15:37:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38567caf176sm7111876eec.25.2026.12.02.15.37.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 15:37:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so8187219a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796254645; x=1796859445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkj84597nOoEKgVNqqI0GkweMB8GmTc1LwEoFRdJPns=;
        b=XVd5zNAy5jCtgyAeb+TB1itnz6Od0MmRLmrsljBLvAGG8/d4uuuNLqzY7jSELp0+pZ
         3iPUErF7OIoiZ6xSDQdebDg1eWBhv4plRRE3jZzGaeACXHpvmYpz6LVf4chFQq0p1UZx
         2wWzE623wHZCAeMA8GCHT2YxNjecwT200tx50=
X-Forwarded-Encrypted: i=1; AL+hErGY1KJLBzf71u1gHRmkK8OKjaIvSZCuhXoV3XLjPYLy4ZHdtjQpeRn478GUMHa34AJ+Mouj2DMiGJg+2pI=@vger.kernel.org
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr435849295ad.3.1796254644885;
        Wed, 02 Dec 2026 15:37:24 -0800 (PST)
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr435849145ad.3.1796254644417;
        Wed, 02 Dec 2026 15:37:24 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f16e685d36sm30145625ad.48.2026.12.02.15.37.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 15:37:23 -0800 (PST)
Message-ID: <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
Date: Wed, 2 Dec 2026 15:37:22 -0800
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
Subject: Re: [PATCH net-next 0/2] net: ipv6: add strict RFC 4861 6.3.6 default
 router selection
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Hideaki YOSHIFUJI
 <yoshfuji@linux-ipv6.org>, David Ahern <dsahern@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>,
 Jiayuan Chen <jiayuan.chen@linux.dev>, Angus Peng <angus.peng@broadcom.com>,
 Maoyi Xie <maoyi.xie@ntu.edu.sg>, open list <linux-kernel@vger.kernel.org>,
 "open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>,
 bcm-kernel-feedback-list@broadcom.com
References: <20261130222631.1786545-1-florian.fainelli@broadcom.com>
 <20261202082914.GA2477721@shredder>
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
In-Reply-To: <20261202082914.GA2477721@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 00:29, Ido Schimmel wrote:
> On Mon, Nov 30, 2026 at 02:26:29PM -0800, Florian Fainelli wrote:
>> This patch series adds support for strict RFC 4861 section 6.3.6 default
>> router selection along with a self test to exercise the newly added
>> sysctl knob.
> 
> FYI, I don't see this in the review queue:
> 
> https://netdev.bots.linux.dev/suie.html?delegate=netdev
> 
> Most likely because the selftest was skipped:
> 
> https://netdev-ctrl.bots.linux.dev/logs/vmksft/net/results/934728/176-ipv6-strict-router-select-sh/stdout
> 
> Reproduce using:
> 
> https://github.com/linux-netdev/nipa/wiki/How-to-run-netdev-selftests-CI-style
> 
> Please resolve this and wait for the AI review before posting v2.

Thank you Ido, is the AI review going to happen if it is not in the 
review queue?
-- 
Florian
