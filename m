Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294623;
	b=a6CRbBzrFPVdYL2C8ziSHP35WKK3acIxx1iMVx8DIOm+8MwZxjI4Gz7LI5faANW8Yc5u
	 pd+v90jUoxfr2256bNt2Tu05HHQLpWJU7sKKXLyIBLUCKX4GFdnB7hE8nxtM9j7xcgpBP
	 rfCE56gwcoZDeFiJlTqNoJEL7/LU8D7GMQQn051gt1mNx8QNlETOXarwRXpsvryJoH0Ve
	 pLtigQFvqF/uRHs1D6v3+OlBtwLIY01ZSlwGD/g+myxnc+gf2OGvO3sVumdErxTh69esh
	 +fc4eiYV4pXx2XdrMS9SmG+9Nsu+6oaqgb+VQvAqd5uw20RbB7mqW81ynIoseRKQnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=f/ePVQld4q9c+dCNIkVDiKmaeZyZoIXIzgu9EFAuZLraruTE8fzhbxc5g/XiIo2tFpPK
	 v/uM3EqlWP/iv71w+bNGzqhyWAFaO+9zksWWKwJGZx6/VBLxp4JM9xR5vBEXQQ6ifBCjN
	 egm1SLYztNqfmg5R6kV+jWRvAp7jmhqmpVEolCYcl2LgHOcp5mBb/HAC+IBOn57Sr0cta
	 IgCmy91Hzc87tHt1CaGg/89aMzOdJNT07M+P0FiGBVvl/oswXSMGtSR/ELCZxLrJ3Ky+v
	 SU9F+nIqWjFZsc11oiy5V7GwbhehWEh0Fy1t52JmQGNNZ3+9WT9yzGcso7mhhjHnHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF512606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF512606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796294622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=SPqhbny2AuEKailsQ0by0V0HcRS9EZEgFt/J+ulUnZkJnHJuN3WYxmTiMsNaJc6J87D1nf
	2YeWtBtQr5fvN/Pu9+cf9vku67TyvtdsjmIQZ6YLLSrPI9Ct9JYS+29blyIyKIIO/5lni3
	mK1FvVDpEyCwM2jNaUbemaGKPHITXRY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-106-dpXx-m5rN5aica8xJqf2WQ-1; Thu, 3 Dec 2026 10:43:40 +0000
X-MC-Unique: dpXx-m5rN5aica8xJqf2WQ-1
X-Mimecast-MFC-AGG-ID: dpXx-m5rN5aica8xJqf2WQ_1796294619
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0461e040so12000008f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796294619; x=1796899419; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=rexBvtzDiLKoSBqK7pf1kTxX9mgvtCbgPMpVjCN+jM/uz1XpHID5lU0hPg4xC/Qedw
         sXY+/h1YEhniVgqsuRnfNZnb3xqoAtDgrDVVj6WR2cCzWQ6yX1nbP0K1FmFi9NxyCSpG
         CBDUqtsUYkB++F6iWN7DYk5iH55U94DiOzxGu+R5najPVGM14LbKW4u/CfSYrUaKdEl8
         ZLp3U8Jq0QwRFUvDlcN8BaaBIAiHpwW3WDlxrnsoawrXl+i7xHCBA1GT86JhL0t1ZAga
         AgHPwCcnb4whr6HeRDbZ3mvG67F0cPD0R0vlnv1lNbkdkNPxilhfrJYD3vl1U2ghvShY
         GGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294619; x=1796899419;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=Wle/xMIpKXstCrlqJg/CigugpoUAWuRKvx1id+ZkL0X9u5vtsoNIMWdTD9negAGVJG
         Uxce4VfE0c7X1V9TtqL54Zd7VSR5zVlKTIiIt0z6sfw2Ey8GaCBH4EGLluBWi1OwykjK
         rfcUkSikCnj7a1KlA4rTKx0pfQTiV8zG5ZKLZWneSW9OFt6RfdBLwLfoKrdj6AzuT18Y
         c0/sSe03klsyEarz3AUusPER1tt1V3lkg/hplJco5Jqc7saO2U9v40txKU2dPbWxtuzE
         vJRZs+AZt4HPF0S6SBRLDrvvUxgoP9pbW0JtRd9fNuU2ROKFX5M+/LB57JjtnpTcLZZO
         aGjA==
X-Forwarded-Encrypted: i=1; AL+hErGH2w5hY/U6V96xjiPdFpt3H9qem6sRm5y5ow+7sULA8IFKU0XnOBGbXTWhG1X9+OcVyQcQBI0mYE2a1Cc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H+qEYEWZMR7YRjphmzCnn2Cp2R7OR0DDHyykHB2bU6N7x8+dr
	bNdYy/9BXBK4dDfGBYm2x7LhhGeAb2C/p9MXr4TNmAUYVkw1edyeRNcU5fdC8mAVv1wLHnYOg4Z
	EtdL6+7Vnkq/m4OtKz8XPpYpGm/KUPWxWUENn/VOPquKKYJavq3c11YEHT9X+6WrE8A==
X-Gm-Gg: AZFdTZfD4TYXc03R/54GoJaLgw00QkG2Sy6j/WhnTSqQ3nu8LJRO/gOM/YphNP+IAaO
	MkKnQUkeXq+IYgtAzMATKzcLuF7eRYBRYZWD9VjflXEJlZnO5ui4LAiUKeXUFI331weqpJ2ypr8
	exPcqBt2/5/FTCeEJM+8luG+fwhgpaMia95LnCFz30JBZzDYoHZzA8sQsDI/fG47VhV3Lgsefu8
	vrPipSsQSxaRRJiMssMe1drpoBbJ55sYvUPGZglVemiZ+amlBBrqRLJjyBBpNYmSomctov1+6dE
	NWvgMni8JJJjlUjpebhlCo7RWjFEFdY/5o0AIXFYJijEowJrO0i+LkScqTLSxJclPXTHiGixprp
	VRYNFFbZAMd3x04gU/xD9Ho9BQ342RAOmIADNU21vUk9es54sLMA=
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577200f8f.42.1796294618849;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577138f8f.42.1796294618245;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
Received: from sgarzare-redhat ([94.32.63.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm79791226f8f.56.2026.12.03.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:36 -0800 (PST)
Date: Thu, 3 Dec 2026 11:43:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowang@redhat.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179627895906.335073.17960904565008606745@gmail.com>

On Thu, Dec 03, 2026 at 06:22:39AM +0000, Krzysztof Woś wrote:
>vhost_vsock_set_cid() (drivers/vhost/vsock.c:832-867) updates a struct
>vhost_vsock's guest_cid and re-inserts its embedded struct hlist_node
>hash into the global 256-bucket RCU hash table vhost_vsock_hash
>(DEFINE_READ_MOSTLY_HASHTABLE(vhost_vsock_hash, 8), line 46) by calling
>hash_del_rcu(&vsock->hash) followed immediately by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) with no
>intervening synchronize_rcu() grace period.
>
>In addition:
>
>1. No early return when other == vsock: Re-invoking
>   VHOST_VSOCK_SET_GUEST_CID with the device's existing CID falls
>   through to hash_del_rcu() + hash_add_rcu() on the same bucket without
>   a grace period.
>2. Unsynchronized plain accesses to vsock->guest_cid:
>   vhost_vsock_set_cid() performs a plain store (vsock->guest_cid =
>   guest_cid;, line 862) while vhost_vsock_get() (line 81, under
>   rcu_read_lock()) and vhost_vsock_handle_tx_kick() (line 575, under
>   vq->mutex only) perform plain loads without READ_ONCE()/WRITE_ONCE().
>   (By contrast, vsock->ever_started in the same file already uses
>   READ_ONCE() at line 311 and WRITE_ONCE() at line 640.)
>
>Overwriting vsock->hash.next via hash_add_rcu() before active RCU
>readers have exited their read-side critical sections violates the core
>hlist_del_rcu() contract: readers currently positioned on the rehashed
>node are silently redirected into the destination bucket (or back to the
>head of the same bucket). As a result, concurrent lockless lookups for
>unrelated live VMs sharing the same 8-bit hash bucket can falsely return
>NULL—causing dropped packets (-ENODEV), missed cancel_pkt purges,
>erroneous ECONNRESET teardown of healthy VMs' sockets in
>vhost_vsock_reset_orphans(), or repeated/looping traversal within an
>rcu_read_lock() critical section.
>
>Fix summary:
>
>- Return 0 immediately when other == vsock (eliminates redundant
>  same-CID rehash).
>- Serialize per-device CID updates with vsock->dev.mutex.
>- When reassigning an already-hashed vsock (vsock->guest_cid != 0):
>  unlink via hash_del_rcu(), clear vsock->guest_cid to 0 (WRITE_ONCE),
>  release vhost_vsock_mutex, call synchronize_rcu(), re-check
>  vsock_find_cid(guest_cid) and (under vhost_vsock_mutex)
>  vhost_vsock_get(guest_cid, vsock->net) before re-inserting. Clearing
>  vsock->guest_cid to 0 while unlinked ensures that if the re-check
>  loses a race (-EADDRINUSE), vhost_vsock_dev_release() will not
>  double-delete &vsock->hash.
>- Use READ_ONCE()/WRITE_ONCE() for vsock->guest_cid on lockless
>  read/write paths.

1 commit for all of those fixes?

BTW it seems your LLMs are founding the same issue in the last weeks, 
so, please, before posting a patch, can you check if there are patches 
fixing the same issue?

https://lore.kernel.org/netdev/20261129050514.1278990-1-phind.uet@gmail.com/
https://lore.kernel.org/netdev/179602872770.13688.17108715679213800277@126.com/

Please test those patches already posted, and comment on them if you 
think they are not complete.

Stefano
