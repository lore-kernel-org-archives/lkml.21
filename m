Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404949;
	b=wkdZ6GOBy8iBWnj/BRyX9ioBljOUpfJnVAX4R8HCNzEaVmim8NDZIk0LZtjOsL8kd++t
	 jI6xM6Ks8wfkH48LWYGGHR2wdYKBkPrVb1+w+e99ykB8/CgYb+Z2SgAXWcLB9UlwusT4s
	 yfbaSAuWtfl2wo7043NmX9oVmaKlhOGE7Cv5whzI+q8Tu/Z2ISEIv1uYByXlI+YKLIxXD
	 tXBA1GYkLp+JRBppZKTNiNuVX5T1tYjHDzXcXDfol/K5FNtUt2cjghtCY0o0Z83oLgxEZ
	 n0Frbqs66/d1EqAhDhj9CP6frNZlrFGH6rTmdRtwZLDJCauxYmsm5nOfIv79wq8kwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZE7iBfRmTXQCuYOyFn0L9sz9oOBX/jJd1yu6RBonIks=;
	b=Eeuu8y9HbHJIbdtQolXLpvdZUvL/aXN4Uf0/ZaJV0eCmHbO+hiiha7ew5abYqRopjT/I
	 S5wTp19rDLyQS1nqMrQVFmQpoyCrgMdzEyG7Aux2XLdQZ93P2zCv6mnqaLfFlp2Uu0UV8
	 tD1SNTmu3KBBF4FbeCEQI2LeAnmP6q6iHLP0ipL2mYRpx4YLGj8DiyaNQScN8rQLQKzeE
	 YKvqTEbUqLxzUOkEDKXR88Pd/dnLroe7qZlHZQ/EEe6c8wsvNIzksNSb3/IGG9PGQ1H4I
	 PVMQbUtAraxApl/YAPQXiwV6UCZNyg8uF/HRlCvuI5XhrTe3QCqTL0uR6LM4OVUkA8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="VQ/zfWWW";
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FB9606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FB9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=VQ/zfWWW
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b00cf8f411so1250011fa.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796404947; x=1797009747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZE7iBfRmTXQCuYOyFn0L9sz9oOBX/jJd1yu6RBonIks=;
        b=VQ/zfWWWY0W1Lsh8PLQUSgvZom9o8Utz5GqkFAZP8vKMNumWx3RvJulK+rXoKjOapJ
         6o/Nvk+P1P8fPYzlUjcFXn0vWhl3VoR93Y5Mt7kQbStZQg4tct7LfFpS/KPyao8hJmwh
         Y3d4TiSaewsiiXnBtExEFsWhv5uq0RNh8+RgyorK8k0g517oNV0LLlIIyi1LFfAgfjj0
         LcyPfVtOBJyxtgY1I+q4mPFcSiAhtFvOD85Ylex0+gPHxDThfuTfWCsQ/m9+t/jLuFsk
         js+h9CiVpOlq+obIvOQVohDKw9p4/8PUouVlrakRgnvFphOPK2VCATbuMJIgb8Adar5k
         8zJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404947; x=1797009747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZE7iBfRmTXQCuYOyFn0L9sz9oOBX/jJd1yu6RBonIks=;
        b=y+NqHJSmlOQ2Z5mgL/jjcKJS8QVBn7DlPvfvJJSOkxCjcJrT1Yk5R3Dm3FY98YIKAZ
         KZMdYUJcOOXHzCQnXD5bFMObSufRylAALf5ssdo2iDKGfEKX2OXvrVUyYgRXsR0kLE77
         jKXC2Dg8lIWD+Fl2MR1KAOSVlMe5u79Uvt6sbWhVEC/CVGEUfQNQ3E6hqyys5lyB4Xsp
         E51m9tiWnZbWbRHBxp74hNPsqOGJjZzmYsVkNCLwsKEyDSJ1L67ETLJMXNX6JY3QOodS
         O+imf7RfN2qbPAxJNxtqvbg1TOFFy8h6t8uxP577eXYp8ujN1HasHuUiaJ7xHdQ7UsEj
         km2Q==
X-Forwarded-Encrypted: i=1; AL+hErEsAE9tgykwHmokYfCwTrVS9ZGBYwucVdVvqKtH8uMaHRU+2vKL3KIYacg64dQD76+1oCIUIRUV/9kKCI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8banvI8dRcDfuMKO8oys3y9jj57azBp+oVOUVRL3NSD3ldstkk
	GGJW5fYc56GjeDUJqF/5BwePRk6KYad3OmYaXajdM0cAWtjRZt/q1njv+am7fH03qnk=
X-Gm-Gg: AZFdTZcC3C1DHOeO9UxdBXsE3PmF9SStf8j0quu7YC2jxmmqJphDCEqKYXcRcZAMrFJ
	pspcYcFQa1OTNL9Ex0LpJ9zFG7UCGx1DPfcmefaElfLBWm4HEC/e1q33UaQb0jDw3fWuSYXfh6h
	xRRdwViIVC8X4HJa1fD+4K7Z3eMPs/yVYZ55bljlUvyjoaRwAuVXRsXBpqblZ8Vgoof2cj2lEhc
	Nv0k9bKZRgyDTbtL85hKYpEKpAy0VOvdo86p6I9MPmFfXrLMhWh/64jhdWSAtW6c/mG63zUCXHD
	fA5gzI7Wxxe+/KIGAF3drAoDpGvWpBHfVT0lya1BobAyvNIxVLTn7g7bx0QLRHGmN/lgCXMELd9
	J8Jr0tBfnH1QyOBAyjHxsecFHIBoWXLMlF54BtgqTRWVSg+nG4m4nrcaiSoXuEFBA1uj3sKg1XY
	pfCqQwkl7G60uakT/rI3fDQSwa0uxzHppfZhYvyTIfc/BbWcy7NVM5u0ExchkLbVBWE7g8inZvE
	o560rwREG0o/UQMO/JvO1bGEInD03K0CdhBXPxtV3svsFstdtLLEg9Y0c99fSTHz7Ecs3T1zVnD
	llQLDFy3b1A9Mrleulto9JlWLLBZ3WOAKoxtFvw=
X-Received: by 2002:a05:651c:41d4:b0:3ae:25c8:dc9a with SMTP id 38308e7fff4ca-3b0043d1c04mr7081171fa.5.1796404946846;
        Fri, 04 Dec 2026 09:22:26 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb97sm9665451fa.35.2026.12.04.09.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:22:25 -0800 (PST)
Date: Fri, 4 Dec 2026 18:22:21 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Bilal Hashim <AeeSec@126.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: team: wait for RCU grace period before
 rehashing tx ports
Message-ID: <axL2wi7JCUZUKBM8@FV6GYCPJ69>
References: <179602873965.13688.342290887566008585@126.com>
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
In-Reply-To: <179602873965.13688.342290887566008585@126.com>

Mon, Nov 30, 2026 at 09:52:19AM +0100, AeeSec@126.com wrote:
>In __reconstruct_port_hlist(), when a TX-enabled team port is disabled
>or removed, every subsequent TX-enabled port is unlinked from
>team->tx_en_port_hlist with hlist_del_rcu(&port->tx_hlist) and
>immediately re-inserted into another hash bucket with
>hlist_add_head_rcu(&port->tx_hlist, ...) without waiting for an RCU
>grace period.
>
>Reusing port->tx_hlist immediately after hlist_del_rcu() overwrites
>its next pointer while concurrent TX softirq readers in
>team_get_port_by_tx_index_rcu() may still be traversing the previous
>bucket under rcu_read_lock(). This can cause RCU readers to jump to
>another bucket, miss active ports, or loop indefinitely in TX softirq.
>
>All callers of __reconstruct_port_hlist() run in sleepable process
>context under team->lock. Unlink all affected ports first, wait for a
>single RCU grace period with synchronize_rcu() if any ports are being
>rehashed, and then update their tx_index and re-insert them into the
>hash table.
>
>Found by manual code inspection.
>
>Fixes: 3d249d4ca7d0 ("net: introduce ethernet teaming device")
>Cc: stable@vger.kernel.org
>Signed-off-by: Bilal Hashim <AeeSec@126.com>

Reviewed-by: Jiri Pirko <jiri@nvidia.com>
