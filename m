Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318746;
	b=gd+qJhJGrPVnjN38FxWql8rxMDN8lIuH/WMvuuOzR5MRgXEE25QWThdAZSPzO6d+PDIW
	 +iREhUnYllH+tlB55iKMsJlHOpFEAae/u2/5ThUTvQs9i1NGkZesHx6pcMgC6hBj9QftP
	 43Lk9biqkTQ3EhDUjQonAMMuDqOIOdFTuIqth3PVkAmUNdyKY4K8rh8gChKKIbPw/5vM6
	 hBvssr2U9/UFefyU6AdLGYFdfeck/OSQCbPMZq7AxjxUHXDVVUYnZBo7oEgJeht2dEPCc
	 5GyiY85jXLWUWeR4rRNWsm6F+/+5GX6oPzIPQNc9y7bc0Mesp1nmLdY7mMiK1sLUxpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318746;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
	b=KtFaNnZLIzkV3gIaw6zM4dxgx0UEj5yJQ1l99W7p/nNlGpMelNoGiP0zEkYEBLQzAI+Q
	 0xjyqHQ+qT/joNP9Gx+eWZkqwv/5w0iCbUQiVdIhG4HKMFxceiN43MUXb/y02JsXQpqqi
	 wSx5ye01sZEew4rj1aG2hw/nsi4HB2h3k6re2XdXvc+iXV9S45BD5GhcYZEKH4WpZadcW
	 Spt73uPXemiul4Loq2NgdgxlSQHopqxtvew2J4v6U4tukZPgDDItIL04Lnfb9wR+Wqfbt
	 WSpIBLf76z9mSdV3FmZ26p6AcPkq3Iioe6gpFuxc3Rv/AhXqIjtzTZdoda87HtEjXhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S+aQOFjO;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F7D606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F7D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=S+aQOFjO
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so46343a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:25:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318743; x=1796923543;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
        b=yGzFJ9vOwwvAACzxEd14bCYv3Tb4d6DC3qGIuYlZyjJFRlSODDEKWiX95+6hjfdOoG
         S3HgOKXgUKxnTpygQBoC2DlvDpEfdukvLEx8NBJmaKvk3ZytMzs3B9adzef33zy7tq3n
         bwlm0KtwOxDmObV+ejuMBAihJHE98hpBvS7g69C58LYRQSEGmzLQihcpXm9Sb2PC1drh
         zacsUZL5TKhL0gGhho30zxEiwsuCwVbi4klns8j3tTbgHQ0WQKfIiU9Ypwj4Do4ZDmqV
         xJ0id01M5zvmw52p9vvbB5JVwEwC7tdMoVf38w409wIdGKDmPTOkLqZjmAkzi2RBRaTC
         tn3g==
X-Forwarded-Encrypted: i=1; AL+hErEntI55m5yz9Z3ldB7WjpcmfDREvwBJhpbzJ5+g2Q9qsDO14ZJVDE3+At5hbSvpd5XLRZ/NRmPlxCd+ZMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cptFgz2FRcbDzWftO2DIUXSocuSDkDWbP1EEb++ZHTnMDg7CD
	Abz4yBXcE3OBIAyPO2Li35FDQYV75ygYn19MD9nS17azEpMkmop4WG94EtusiC30OKcg1K2Zkhn
	h8zWX9sTrzBPD64O5eBCh+HpHlqyeBBkHyVTzd3Q6mbHbvDh3GeYx+M7MkLt0qpG+oszZCKG4NI
	K1m/BwAlk71F/SeblgaOmSIjPS2Hl/o6zIsVyfuIPba3ACEkit7rdWZ/Va2AfqkQ8RDr31kHkAS
	/zrCRtG348nF8Ym4PNrtB5G
X-Gm-Gg: AZFdTZdhFm8CvZqvu/+G/q5o7Y9Al9I0ijGZNv6AboTuyltlr67Z+hnelWDX2nn0r7o
	NaB4Nk4Vc604auqhJhTFxhLGWmuRHu64Z9nn/KngENfKwsHec76stJitSkMwjymIPxU2U+Sd1HL
	K5XK5Ns8NMc0u5ToXAAvV/T4UkRlFtvUi/cIZVH0JHhXsZ6JeNv7iFpYim/D65A+LcFwjRuFe8x
	b6eguziOO6AnAJ/dk/OGsPAqd8pRxtKTpiQsg9+us27ThNAaBr3JsnhgFlI9/VPlIZOeoouwgGU
	kCdTlY8atkFtzpzuxHwRyI+l2+fgklWvbmbtIvhxiikqNNQytTcOZnLZnoGEkWE9Z6TC7nC2U6m
	5Hxqi6M1Obuz2SXTvKiHUCI2XwW1vRrRZ0XClUqOxO4CNPLHKd6OgQ2bgxF8u8Jtg9ArzBvPYn+
	GUfmR1FfJkK5uMUeialMC0UtAXPMG/Ad+7pblducmgVcw=
X-Received: by 2002:a17:90b:2f8f:b0:3b3:ba43:54c0 with SMTP id 98e67ed59e1d1-3b41c98a338mr38431431a91.15.1796318743190;
        Thu, 03 Dec 2026 09:25:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41cfce08fsm12138710a91.0.2026.12.03.09.25.42
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:25:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0651873abso842805ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796318741; x=1796923541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5LxoCbA2Gr7zMWipBYdTdW7843ayu3Ldwf7G6OmRMNU=;
        b=S+aQOFjOCirlcvcv2wDe88IhYwsuZCdca271seqEOOe1BVcQ0z5+fkdAVhe9br7jDe
         TmrW8IJZi1wUgsbHogXx+Bn994VCQDflqcQjOCaniNxBKrhLCbqjuIa6WCRSG00xaeZa
         DexC941AGsLp9XZgWFPqSzSgo8xtjIl54MmJM=
X-Forwarded-Encrypted: i=1; AL+hErEmd9/N/LjI4bqeTYtQzqnfFaQOC60656vivxgG/2XuCPbtDwbnJNp1tCSLQf21REaY3RtaUtaNkKGEB2k=@vger.kernel.org
X-Received: by 2002:a17:902:e74c:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f03f0c1a98mr432412895ad.9.1796318741459;
        Thu, 03 Dec 2026 09:25:41 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f03f0c1a98mr432412635ad.9.1796318740983;
        Thu, 03 Dec 2026 09:25:40 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215d7sm220236865ad.65.2026.12.03.09.25.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:25:40 -0800 (PST)
Message-ID: <2d5903ab-4468-4ef7-b1c3-bebc25361980@broadcom.com>
Date: Thu, 3 Dec 2026 09:25:38 -0800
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
 <55909218-9209-46f7-a7d8-8c988702bd72@broadcom.com>
 <20261203080808.GA2943151@shredder>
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
In-Reply-To: <20261203080808.GA2943151@shredder>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/3/26 00:08, Ido Schimmel wrote:
> On Wed, Dec 02, 2026 at 03:37:22PM -0800, Florian Fainelli wrote:
>> Thank you Ido, is the AI review going to happen if it is not in the review
>> queue?
> 
> I see that it was already reviewed and currently embargoed:
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130222631.1786545-1-florian.fainelli%40broadcom.com

OK, what does that mean exactly? Is there an explanation of the 
terminology and the different states available somewhere?
-- 
Florian
