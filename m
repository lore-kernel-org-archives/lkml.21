Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899921;
	b=nQWZhViXSK81UMgOFu3SRjCfdf/oUFPvgFmLKQZDzsmAjXiuXzLYOivnlBMr89jRtpfe
	 a41W5/xHZHiivCS1PT69RP38shcetjRZ/B8pNq9+zt8OHWKMahQ8dOIIC88TvHdpcrvoZ
	 ptkgJqxVWW6hLWW8hEvewCanT3knK/1gqpU6FbovJMy1r9pAWFPH2waNVxJocQSRdHtBG
	 c0RkN4MaI9HM9jYi1tWMjtuVMFwJP2uLcgdg9r0SIP4Tyg1WYz4gy4d5xhTdhO9+QybfH
	 wXaRneg3r4hkxkv5CiEj+4jxhaXtV6MmacHuGULg/ENB1jWz4leRWx12cVnbdpj+BFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
	b=rFv5YsFyg2VnW80IFQETFsbNSZZqvxuSs7EkQH+btoER8v1cnzrRCkSVLXAr1V1JWTTV
	 UgNZHWmMOkbjzx4WzHuUz4scb+N6X4Uzo6m/2UsR7PDOeflLHge5pL9FyH6dsW11rgicN
	 Wu0cj2FVy9ZHSN3OxZNAKasm85z0i+voRnQh0neDcSEGIrP07Wd+NxznT8/iIyK/7LMRZ
	 AXhBodZXt3kEL0IWgm4Jrsby9hdEY7sktlTJQ7offmtAdZvW/SHUfNDpT7tSsJzL235S8
	 bRjpDfPhdQ1JXKgfO6izt8R1l2e0tSWqnwhkhlabKPVHo6cZLrYeUIN6cvR6xVbxPsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7bRO638;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEEC606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEEC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O7bRO638
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso964313f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899920; x=1797504720; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
        b=O7bRO638GSCwuRKqM7GxKuSa+t9ItmAh8hxqhMswVS96ZLD1Kj8fatmSW9gCfczB2Z
         GxvpzAJt5+kyPImYglpcpTo6avFY3FD/UhCTT8i+2ZbOMLFNPHt2IyXpVbuIIAdxV2u7
         EvGQQchsIp6eFdwmU3kdXl48DcU7hut5pTXe6cUbUCLsIATae6i4oC8nlFzQwzwGvT/w
         9hT0pOetovif/f9CejsUBx13Fqvd/nMZe1J408cx6L/iTrY6TwQcdrCFG9c/Z/HAkKzJ
         3Wqs1QpMchT5tJW2MnxEl7LRup6OrWnwp3o6K+fqyJebYsj9z2YR9EwPV745L4RpKhbf
         i3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899920; x=1797504720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqoz4Z+ABQtNwoboB9i39941c0g54DNEU2yFqdOj74s=;
        b=pq2voBZFVP23aeAPDypDhL3q+KkH7cQhIZ3zppdl8Un7wRZQaqMWwl79DiZ8xvfIo6
         L2QA8llRSoeemO/J0pH52md7rREMMVzcpwWw0D+O8HCGBXa8lRMhNC9mXHAN6I/NoO1r
         mstidT/ey8rut/ePGWYaAMIuz7d+Q47vYaOo0G1LpEav3bEzW5C+87j6Ek8/OZa3Zb1l
         J0VFdBMs1lVzdMBvUiHWAdJ+sThoGO4S0vZn1rWpWrFxm29pQThrqxjQncFbmj5oi2h9
         dnnzSNEP3jNdb3Sqc8kUtXYV8dkdHHIxLxHE1B7PkQDIh6Pjfp8ssnqASfmGN9ftHeSQ
         0a/A==
X-Forwarded-Encrypted: i=1; AL+hErHVeoUqzaN5Pm08MF3/9llGoZ412zKdYyylWBUdJ+PbWIAuKre54cqyNureRY3rqOArrrvJ3cZshSX08ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzTiVzx+z7KVP/9Ans30LjwSSKda4gUJ25mjadv70X9d71yvq4
	kjewnpr8D5Aw9IWthkLBBvi+jzpDEYLESFompZ1JWv5M8ueAxzNngspAcsSq/aiWE43/Rx/Cj8Y
	V2F3wWQ==
X-Gm-Gg: AZFdTZcSyswn5AS/UZzgF+XiiKqRO5/1BEskolebIdzDQaGDFxecTlHkJ7c2rwUbPqu
	81TAMgMotfRmDspCHb1vZq8xzjyGqVfJ/aw8unVfxbV1cUs0ulUb7Ep+9WFjS6dmfg/NsllClYW
	oKhCJTqiM+sCdHid8vKi2ypAIYyeTigu+jImWSOkFdnExGMl2vNHdxZ6az731CfJooZrk+UEULs
	cPGoVdwjFwxYnVdJqlhQYsuki2t6iSrai3tESV/5RZIT3GwCETaCXA3J1XrLM95ZSmTBMKqkRuB
	FPd3aMSws29YXaYSEdunb9l9/aOM3wI5vvRZ6w+NLT+8G+DYZDIjYL1njLnJGsJUd2HF8bE94Qj
	Ysg0IVS104ScvM+7/u7Q9u9pX4OmoyEW2d5ntcOl/Iw2k2NDaYBdEJORkEdG0kMUSFsfem7PA8F
	GB2YB7TJOe70m0gaMkQt7NrxOG2cGLb9q5k5F59O42x7b9Uyu3rpqjysl4QaEJflkuUHmzKXlh3
	Pbwf+fuGdCt5nYyHH8stOfXoURQQrZ6P+Nb9j96nkxmDYkuWMuVpJSA0YmAWnhvxoCBD5LUiTm9
	PahFH8my9ak7tn+r3tzSaZYT7Y7PI9SULl4spD3T2VwwAIYySZJess9iatEppNnQUmcEiFtWw8K
	lXqXSbsc5rrMAMlC9iskZ+t2kncyBorKZlSciPIR0YMM=
X-Received: by 2002:a05:6000:4556:b0:4c7:d25a:640f with SMTP id ffacd0b85a97d-4e0453c7222mr6864526f8f.17.1796899919342;
        Thu, 10 Dec 2026 02:51:59 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm11254087f8f.0.2026.12.10.02.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:51:58 -0800 (PST)
Date: Thu, 10 Dec 2026 10:51:55 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
	mathieu.desnoyers@efficios.com, kernel-team@android.com,
	linux-kernel@vger.kernel.org, leitao@debian.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ring-buffer: Let the reader spin on head page
 update
Message-ID: <axqES92R6MrB5C3n@google.com>
References: <20261208154602.828769-1-vdonnefort@google.com>
 <20261208154602.828769-2-vdonnefort@google.com>
 <20261208165141.5016f74d@gandalf.local.home>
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
In-Reply-To: <20261208165141.5016f74d@gandalf.local.home>

On Tue, Dec 08, 2026 at 04:51:41PM -0500, Steven Rostedt wrote:
> On Tue,  8 Dec 2026 15:46:01 +0000
> Vincent Donnefort <vdonnefort@google.com> wrote:
> >  
> > +	/*
> > +	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
> > +	 * to HEAD, effectively releasing the reader.
> > +	 */
> > +	if (type == RB_PAGE_HEAD) {
> > +		struct buffer_page *prev_page = next_page;
> > +
> > +		do {
> 
> 
> I always get nervous with loops that can turn infinite.
> 
> 
> > +			/* Interrupts might have moved the head further  */
> > +			while (!rb_is_head_page(new_head, &prev_page->list)) {
> 
> There should be no update hit here too. We should probably add something here like:
> 
> > +				prev_page = new_head;
> > +				rb_inc_page(&new_head);
> 
> 				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
> 					return;
> 
> 
> > +			}
> > +
> > +			/* Try to release the reader */
> > +			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
> > +						    RB_PAGE_HEAD_UPDATE);
> 
> And here:
> 
> 			if (RB_WARN_ON(ret != RB_PAGE_NORMAL))
> 				return;
> 
> ?
> 
> > +		} while (ret != RB_PAGE_HEAD_UPDATE);
> > +	}
> > +

Ack. With the two RB_WARN_ON, we should never loop indefinitely.

-- 
Vincent
