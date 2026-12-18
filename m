Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559226;
	b=MhPF5gzy8/Xk5uadKeB0Yo848xTkU+5gwJX4Xzt34L766CHsU0wDvVAOBcp35itMiZa7
	 5VcSLQocYZsjTsyRL6+3wT69/WYKVg5SBZMRsds4qv+176wPZXzr2MvPOTOzn7fglzc5Y
	 lMfPyUlmVKHxmpIgqMp8PjJWt8XDa8r+HHc7SwugZMg6wDD/FMrfIC1zimvcZM0t1FZ8K
	 imjqoMk08Sma8N8EQOwfLnBd8rqNU55WCzYgjCObGLUS1jzkqU2N9bnzU9BoG8XEfeIZw
	 /YlXPw+akHtkx5JiNx5HFhatHQ14ql+7Msu/Asd6QrIqDB20DxcVYGIyqykFBkDUtLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
	b=dV2KJiKd5w0asRwpLY/Jt5GGQLcFYMF3kXSDz0Rm8PHbNPJ5A4cdj93pehLLxlLegh/E
	 aEuWcKkogEBcSreReWljkmAnjVEo49Vgil/AFVmxZOlA3+Llwb4UgFcFxfEELc/5oS2PO
	 j+xo9dAe26iv07Ul4icn7rnCn9zdkx8SXHi+6z5kVBfpRg28ut24kRQvaVxFkzSfn9k7T
	 4QG6/G7WwkxOBhJ1QqhL38he0vvntyeSMfFD/uJqGsVCKntyFZkBGT4+A9u9LximT2UFb
	 /PDrZizrCrwxsx90TWxusxhBR/zAFYZWsP6w80dFJ4zM42YHLJEFYrBjAvr2oXCvU0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IoZ0+3Fn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F88B606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F88B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IoZ0+3Fn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd999df950so10786815e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797559224; x=1798164024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
        b=IoZ0+3FnSMs21Keagv5phJ3d+BbLjPDDvbkbSxqg5dRbupXQEn5cLpYphsBRmdF6kF
         VhdDlwWcnrG9tubYctixcH/2O8FQE+0CJheX4FkOyOIM2aJSvLttllh/2TbgGJ62Rxxh
         66r6L5P9lBckIX9pnG3BhUuXp6UMMHPWkOXelqxPp9sS9oJjosFdqtQFm/XFw+94gSMv
         jNZUV7E1ELcvlzFlFFAExZJG1lUcNf11MGFgSdBNQQrR68UInHufTkcQ8xgOBKHRDfz0
         9LeWIDmJMK8uHKM1Y1MVww6/WMC+FYfT6HuCN00kZWKF+hw2UWOZcRcJEglWtfBCos1W
         QetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559224; x=1798164024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bj8+Lc2gLBEz94KYzLTrJMK1/WCuFXboZoG2ybWxsts=;
        b=QTpGPrgZ0xxEdCCUjEPeN4gZNJBT+cwx4HkyH40xckhM29b7oZjmZvwpquGP9rdxhx
         YUmYVi+6t2PEZIo7ktvShYwkBQEkbY76C78hnsQn/pKIfE1KOLx8SFmLDizvXc84uDlt
         vY+t/zKoFDigggMkJGgS6C6f6S4t9xccvoLzY/McbpIp9ZmMWW6CoJwG65csaSCsBD9k
         AQBtaLoRT90TEf/INFZksCtg+IM1CZHRUjcahgIy5LdHzf0hEm/8XqHjj2LWKFSyXccC
         KeXqWY3RUFnzdCrgxdXb5jlT8qAwSAjxYWUQUS5WDZEBIZO4n8W2rjwM61BfdHBK/QmJ
         bKGg==
X-Forwarded-Encrypted: i=1; AL+hErHvC6dBD0wIG78moz31h6GJIgBqdHYRC0THFKQZMafwFM9lPOYa2EUCIvFect2EQLASKrlQzuhCymZryEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgVJzSsGMRpSCNI06Td1CgkPpK5FLOnFkjtMRPiu8MlSlrNCG6
	6zhqNEBY6H99N/opv7Fb56x1HHCJ0DdrkScuVD1WJvb/a6rUsq8XErkZJaylZMWWJeA=
X-Gm-Gg: AZFdTZcoquJVPgNNXyP9nTBcsKj6b9iono/RTmGZAoyfRHidT9B+ylulgegRT74yel7
	rIF9WFgf/XMNf89zjQ7T+VC6y4dtrHnrB1aiqMhkGnDdp4yfitVlxmTS/2gB/pVFXQ3lRCyGmuY
	2/DXqHZxF4Rk9Dl50td+1zQjBVscSkgwKftagBzaFB+ZQd+lzkoWY79dhl3EzCCEXx2XH+sAWsD
	4edxXpbP0NdswYrtijgrEb0u+44RnwfhHejCaFeqG3VjPbWtHgBnJaSiiXBcJ15wJN8GZCy6L8f
	AR+tHlVC0bcDTPkcV1YTsf27txb1H5ZJ715VeP3jT7KNEqLhhCoErESG0SPRVrBjloSTZTx0vzD
	8h4L4rtTCL85hJ1Egoxcx3RgzL4pgakuP79RAi7kaSqM7BA9BhdSOXV0chMJGNDIzM2I4O86nVQ
	l4W+R+o17nDkEH36d2UwvWLhLlwU20MIkrJe3YY5NMRkAqFQx7BxypZ9aAyQZ9C+m3gpwVs+1cI
	Aav1L3AO845ReTmhV0t+Hgq0Gnz21i0KievCbEJJ4u+Cu0FiNX4Uzf12TkvLN+iNzgr7l2xKM6Z
	qXVBJSB6y+IGtrDKOIQ2dEYy81szBn30EJeX7ZKA4Rk9ihJGaDytAAlIoGcQ9j9nKZX8pVQueHn
	0NgeRO3t38j3u3ZPwnLwjrufaiNLH2Nd/9u7IjzFagRhouVQwRjNAcr9Fgedks1k49fTC6DLYrx
	qoWLVqdWg=
X-Received: by 2002:a05:600c:e551:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bd9e0cc192mr49079935e9.19.1797559223761;
        Thu, 17 Dec 2026 18:00:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893a2793sm1078867a91.1.2026.12.17.18.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:00:21 -0800 (PST)
Message-ID: <87756e6d-a6fd-4eff-aa97-758ee40e19d2@clyso.com>
Date: Fri, 18 Dec 2026 03:00:16 +0100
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
Subject: Re: [PATCH 12/25] libceph: follow pool migrations
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-12-855629aab191@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Wed, Dec 09, 2026 at 01:40:55PM +0000, Alex Ainscow wrote:
 > -	if (osdc->osdmap->epoch == pi->last_force_request_resend) {
 > -		if (t->last_force_resend < pi->last_force_request_resend) {
 > -			t->last_force_resend = pi->last_force_request_resend;
 > -			force_resend = true;
 > -		} else if (t->last_force_resend == 0) {
 > -			force_resend = true;
 > -		}
 > -	}
 > +	if (pool_forces_resend(osdc, t, pi))
 > +		force_resend = true;

Hi Alex,

This does not apply to the current ceph-client testing branch: testing
has 2e63876d2878 ("libceph: check the target tier's force resend
epoch"), which already moved this block into target_force_resend()
and calls it for the tier as well.  The conflict is mechanical; to
test the series I took your pool_forces_resend() and
calc_migration_target() and switched the remaining
target_force_resend() calls to pool_forces_resend().  Please rebase
this patch onto testing for the next version.

With that, pool migration of a replicated rbd pool to an EC 2+1 pool
with ec_optimizations, with a krbd image mapped and a writer and a
reader running through the migration, worked: no bad data, 24
migration redirects, each resent, and the image matches the expected
content afterwards.

Thanks,
Xiubo
