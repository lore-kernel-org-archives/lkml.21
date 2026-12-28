Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452735;
	b=DTa4HuypDmbjyzx5JURyEVa7mQNvo9Jmb07FJ9QKhhQ161edO3q+Y1WEIHGLcuM34ojE
	 aVyb/F5rZxrBOrEmrnsRHTdHAc681Tc8IhrxINPckx8gWAYaEfTMyUEFChJADJgD92jFB
	 gldWRABdCkqRDsSU2YgH57gEh3WJpKbLDE667CnJuH34qBkJxIiXmgLkPZQSwPC5/IekY
	 B9uIFOyD5y4M6ZUhvqYp8gYc8iMun7Uxb97aTYbiQekciKnghfJS2w/1GX6h8a/384TJp
	 BS8trb6dPFRb6/HxJDj/8oItxGKLGIOGmJK2YFm9jVE9jpksd7MyN3rudTRHfVkuJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pUpWGEXmgTtv8K9si7lu5SMRriGKKgucEgIf/gVRRU0=;
	b=cIc6UlflxUle66/J5zRDnbkg3d4t1Ra7N5HdGWrWVgUHdLbKQQh6yo0NPDfOr/UsYuvl
	 xHl342O37em1KDrUyCP+PXl4icSRIQ622H8htM22wAiWpy4p6j0bx9McIOswgPk2vcaUR
	 tU9PCx1xC952yZHH2lOS7Se0Qh4S+ItdaGrGbR/pk3zoZwDOM7Zr28uGgMxUiQFwh+pK6
	 bDwEz4sixiTXYOycwgyqX4GrDc1pGGQLxx7vX2Iz9hD3ybkQ7BL+Am6CRTzG990kTumtZ
	 b7V0vY+p2fgBHpIMvTbvU5VEqBn4lWVqciXDeC4V2mwndwiUnXbMPVlN5i356cLMVDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Ea0Deu7/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FEE606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FEE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ea0Deu7/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1095341f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798452734; x=1799057534; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUpWGEXmgTtv8K9si7lu5SMRriGKKgucEgIf/gVRRU0=;
        b=Ea0Deu7/PxCj/q9/U61mV+O8QrqH7iH23v1+o7RyYULLcUiE8oGzEEeEILBq80WYO8
         C5t7niUjv8FPX7WAKHc0oc5dKciARPnWeT1FQzB2d4ErHfu2y83uqH45wUq+/crb+N8x
         kZcq9gM1VuBNEoYtCXOhskgeAj5S6G6xmdJpCey3i4Nm9RFPJAHEt02ZZYNbTEmkMOzF
         vb9WqdswtLK4grFwQu9tQ3XQTUeyv7KwPQwm2YsTkXnYjUWZYXMqcjEoXzAU3cl/oQtY
         DZ8Cebq3klGaaKWIBplf7WQlOkRdbawNGUwwlmTiFkRA7CjL41lDi7G/N0uVUtgDTC7+
         Ln+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452734; x=1799057534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUpWGEXmgTtv8K9si7lu5SMRriGKKgucEgIf/gVRRU0=;
        b=xpHLNpscS8pi5HnjVHRlAvtnJe5UuFlekcXFMA7PBx9PYqPkuRN1aLsxaosRmeUvoz
         3ij/aVwWC+KAP7BJP2vRRmLLfohd77RJDhkdHvn+QeuKwfojOtqZwdSalJbeXeXnQG96
         Di0ko2k1nUT62IKbaTsAUYJp161ncQLr+cUrTkNWzserQgSN5aDez3QBlgBlKqiSFhT1
         Uo6D+328nIrSq0bMQDdxfO5UIYjXo8kZDzlTl6w6IfE/sMsuTs2MqiwRwEmbXi+Y4iHS
         bPjJWZXXx1rXeragU880w64WAhVLdHT3BjIdWEhz6VdvDS+S/ck/n4CvlFhFRfcinovg
         bvsQ==
X-Forwarded-Encrypted: i=1; AL+hErECLVGNRWSHpicxo4LXSyARIrlG0JGugDvkgesFZyRHFxyBLYs8SbNRA97gUYzKM1LXOaP5YclonOwyCyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGptjgX9iL4qhspvcRfDXDxvXJ35zlL1J/kgpAXdR9nsK/jNFa4
	G3y9BU5TbMRDWumyl+W6cf7hzt9LUVdNIW1UItWbcwVWZjeujBqdbyw2cEvBiEzVn4I=
X-Gm-Gg: AZFdTZenNVurHy1p2EMhv8oEasjYc33NgVsVHtsnF6rMLo8/nOOq2FMyKouq3RMoObD
	cJzTIsMUNvYStAPmrZPNFJxspyM8Oq/CcFWXO3MYmY8AhN3Fv0YMsWxx9/9QMMl8BrOjeO1epfO
	ZDkcX+EGZfBUWSQ9XLPhtmR1Y0kLWyO/Z/egXRdds6mp6mjU0f+pBf+eHppc5M/6S+SEkV4pwpl
	0C0MUC/PUw4Af6sLHwdtHW2nzRWoe4+DRXceXmlc4GwnKPzgCqqg8qQCcXdwcCLhD20MGHXTWLn
	Gqq6oGrUKF+1qr/rtJvdIXwIHCGBzDmXZTU7DXxo6Co9hEeVhXY+xqagUWgcoMXNhABZHd+apiA
	ynJAkRsXwOz801ykc+VijE1Ws2fjW/4kwbQBrU8wL58tbAvVCFQ8iLGKRyi+TlSSXVKBQX1Wnd0
	aY4lP6tT8cJjEa38OBY6eRhCCLfym4tvUwJlN7kdx/EUifaM4IUMo3+AbRFQH8tWWSQS9VrYZ/4
	e6vyJUWp9N3XLeguW7DdrfdgunhL/2nY9qQIQB3rPt6EEJSJLVWzpTFM9BhvqKb8/AAYhVQ5PY9
	PFKwO03H8sZH6QfoT7a928iThQhfBYCZ4YNFYhw1B/rrhfl5ffHkfZK0ifL6mv0v
X-Received: by 2002:a5d:59c2:0:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4effb797346mr30664156f8f.1.1798452733673;
        Mon, 28 Dec 2026 02:12:13 -0800 (PST)
Received: from localhost (109-81-17-209.rct.o2.cz. [109.81.17.209])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm27537649f8f.3.2026.12.28.02.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:12:13 -0800 (PST)
Date: Mon, 28 Dec 2026 11:12:12 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in
 small memcgs
Message-ID: <azI1_Mk4j2RO39Ts@tiehlicka>
References: <20261227185917.2872668-1-roman@kernel.org>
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
In-Reply-To: <20261227185917.2872668-1-roman@kernel.org>

On Sun 27-12-26 10:59:17, Roman Gushchin wrote:
> Commit 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
> changed oom_badness() to divide totalpages by OOM_SCORE_ADJ_MAX (1000)
> before multiplying by adj to avoid signed long overflow:
> 
>   adj *= totalpages / OOM_SCORE_ADJ_MAX;
> 
> When totalpages < 1000 (for example, in small memcgs with swap disabled),
> this division truncates to 0 and silently drops oom_score_adj completely.
> Even just above 1000 pages, dividing first loses a large fraction of the
> adjustment.
> 
> Use mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX) instead, which
> keeps full precision for small memcgs without risking signed overflow.
> 
> Fixes: 61eafb00d55d ("mm, oom: fix and cleanup oom score calculations")
> Signed-off-by: Roman Gushchin <roman@kernel.org>

Thanks. Applied to oom/for-7.6

> ---
>  mm/oom_kill.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
> index 5d48bd862c27..aeae8f1ba1a0 100644
> --- a/mm/oom_kill.c
> +++ b/mm/oom_kill.c
> @@ -230,7 +230,7 @@ long oom_badness(struct task_struct *p, unsigned long totalpages)
>  	task_unlock(p);
>  
>  	/* Normalize to oom_score_adj units */
> -	adj *= totalpages / OOM_SCORE_ADJ_MAX;
> +	adj = mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
>  	points += adj;
>  
>  	return points;
> -- 
> 2.98.0

-- 
Michal Hocko
SUSE Labs
