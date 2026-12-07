Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659798;
	b=gjpYMGY+ZVDx6Sk1RJ7P07b1ZashNidQWkYlD3iyUbzo+czBlpwhHU1m/7PQP1fZyPs/
	 ZlEzKsEA6zEXD5lAS7qki6E3qQdS9U4d9LEvXbsIZoCa442+rNSAfKDKx3cGKL8cYOM9K
	 WeMh+0KM1k57tTnw4Bi/ddgHIYUqUq99YS0VpX15EiQrmvTD6+h0x1YbQXdIGzKhe8FIH
	 dPWXkm4LWeb43mDvpesA+naeCXPeaJ3Vu6meQbhwd5BrSEQj4tJv/TIgcgIVkF97U8aU7
	 RHIAa3sZZn+7BZ1/JYZfZ9wFnVftpgE8OvWOZQLxeuI4ZIYBMcKxMrZOhZGToecwJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
	b=Vo0TWpqiZfE96WOASsU6WeHZx4Lb3Q1G2Sx0kKkaIlFBlz/+7uCpvcSzhHuk2IcrJUdc
	 qVSNuwAzco+oJVyeaju8RAP64VPw73Sjk8SJOzcNxHxwa1swjJdoWgi7kKvSJbKGl9qeU
	 1mIvDfR5kgdAtXAUMWeerJwvyQx6Vw5+nmfFKOSCDvpD+RqFteytN1NwwJFFy5w+8rhjX
	 kJA4QaRuV1P9IxldPg+3k9q6Z5aARdYBq3i8s6jXgoW/n5qeSfpRspo8M8knDvJd8M6PZ
	 5Cku43E9QZ+sANgYIz/WPXoBAGqu3OT/m5qwK2U1ahmcANBXQgkMfhWsJKD2nJEsvKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270CE606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=ZsBbUWLM
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so39608515e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796659796; x=1797264596; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=ZsBbUWLMMb0STJrq9J5NAPFaZr8482r26M+xhlJEV3StbRDpuPGCdRKVLyKRNVGAdN
         jJGStpO+hr904FPFMHgKf04NsETS9raCx3alZZ6WaJCCxQGUDe5/WIpQ3HoAgqKk8EJL
         7YHtxQRjf7CBpAM2CoFiVG8R1X6y04IOb8MyN8fWzPkAn1l0xXUzfd3CY4EcLBMc7Fyz
         J6VkHHisCNI7CijZ+cRda2+qtRzoMeVmy0rjODzzBmuBFhLWz0SVHerkl5NclGo3ith7
         R8Sj7vLKj3kUU8ujOzX9bP1SX45j2Sl3R5GlfVO+PRUqy9P0KlEDDD4QE/0ltD7u7CUY
         aQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659796; x=1797264596;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9seOgLuCopEYFscLfu95tTWoCPXFsIgY9JEwfW7tPjQ=;
        b=o7oxiY6qBl31SyUGWZ7FTCv+428Z1gE1/gUw0UujiGKpVZPTxtRx5yRT5AjN1nf5Fn
         4ZNFGH6YeSxtaFtf7F2+B6yiTAdWiRIoauHo8w/IsEBjdPsoVdXU2OH/E55D/AEb4EIi
         vSkmCZrly0XkzplrQiSQKpMTBU+s0t3GNSRyFNrCj+0cl+kp/okESNv9uVyGEnzy7qUv
         PvHI3RX3okZRsJ5xHx+LegrbEpmORPCdKndkwxrDuQ7S9REGI6x0tzjmjWAaBQWN7xSy
         P8MBbSoe759ly8Ve5zoKeHwBNzzeZA5BHFBaHINm6CBv4d9w8iUUXLBxmO9DfV/eulUy
         BdFA==
X-Forwarded-Encrypted: i=1; AL+hErF47+CGghS0Pr1kQ3BqtYR9ewwvW4CX4Q4QvtiIpGlrK0SZdkMgcl4VX9xIXdDV7vpmziuPkGm8n4e1AkA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gkz+oD5RJZtK0BtB99X6QCDPx/i2lQ6qqC8E4YSQBJ9oY1BAu
	uTLE0I8Nyy6yJaefiXXPPCmTFRXqgReUiWVp2LdzBRanzaRzCcXuzWH4JSip8SJdpas=
X-Gm-Gg: AZFdTZdvo4qb3GERZO4U0OxWgaonPt6S1xMU8q3IEHPOV/GMQn4ViUhPUu1kNTEENre
	B1B+jI0egowjBlkX53ZlWD7QKV1t1T7XET3EomhBqYOhQ0W5lE+6ojlqvuUoxAYSD4z8T9sewMu
	QtEA7C0vK+XtrVYBtIsMtoixOeAatUNO7Pv6/8DjCxDND2urxt4aV7C2cYupm12LuqVcNn+uCHk
	DfUIqU0wl5LHY1UNstJ+Z8R2BzLSN740cAIxtbMSYJqUFOKmR0qAutu4a2irZN/zD9DEjeogd8i
	6ex+gwebB9Q8w6hpOXQAN1J8zvaUMEp5KLbxCQCheaKqvOnHiEEBDIugm4MhYdIoSFzxwinea33
	nJDKWDtnP46CR9pDNOsp7bRhiF1gsIk55pBa7W3fUxl+9ZuC5c4jNHBBtm76NYfog/duDIji+G6
	SP6Su5iV2IjMDw+jU4JmWxtZYfEzzVLSc0dd17nWCQVo6tpzsYLQg1RIzaY/udLv5WIEU3xpOJ9
	KqOsbW5OHqNn0UD3C41khJopB2M2nSfj7DTOoOYROiO8Vw54Ya80m0DLKbWlY1ji1VY2pKENDPP
	yeZ0Vj7c/zEZH+m84PT7HyvpKERPT85fKWfi
X-Received: by 2002:a05:600c:4e52:b0:4b4:a551:681a with SMTP id 5b1f17b1804b1-4bbeb8512bemr235518905e9.3.1796659796460;
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm24099179f8f.55.2026.12.07.08.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:09:56 -0800 (PST)
Date: Mon, 7 Dec 2026 17:09:51 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axbZjG5SxkydgL97@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261202201130.GA1083313@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202201130.GA1083313@nvidia.com>

Wed, Dec 02, 2026 at 09:11:30PM +0100, jgg@nvidia.com wrote:
>On Fri, Nov 13, 2026 at 05:08:37PM +0100, Jiri Pirko wrote:
>
>> +records:
>> +  # Fills ctlv-attestation's device-info.
>> +  device-info:
>
>I feel like this should have some more syntax around it, this is not
>introducing a new record, but it is hooking an extension point set
>somewhere else. Without knowing about that there is no way to
>understand what is happening just from this text.
>
>Maybe it should be in an 'extensions' section for more clarity?

I did this for v3. A family now fills what its ancestors left open in
sections of their own, one per kind, as a record and an enum are
filled differently:

  family: ctlv-attestation-tdx
  inherits: ctlv-attestation

  enum-extensions:
    evidence-vendor-format:
      - quote
      - quote-dice

  record-extensions:
    device-info:
      mrconfigid: binary(48)
      mrowner: binary(48)
      mrownerconfig: binary(48)

The name of an inherited extension point anywhere else is refused, so
whatever is in enums: and records: is new. A name in the two sections
that is not an extension point of an ancestor is refused as well, so a
typo no longer silently declares a new record.


>
>I'm also wondering about the symbol namespaces, how does that work?
>
>Like this is in the tdx yaml, so how does it know to look in the
>attestation yaml for this? Are the names system wide global or just
>global to all inheriting yamls?

Global to the chain. A family has exactly one parent, named by
"inherits", and a name is looked up in the families up that chain and
nowhere else. Within the chain a family cannot declare a name an
ancestor has, the generator refuses that.


>
>It seems like this could be regreful down the road, maybe names should
>be fully qualified for extensions:
>
>extensions:
>   attestation.device-info:
>        mrconfigid: binary(48)
>
>?

I left the family out of the key. With one parent and names unique
along the chain, the name alone says which extension point it is, so
the prefix would only repeat what "inherits" already says a few lines
above.
