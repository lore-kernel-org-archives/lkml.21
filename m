Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067115;
	b=t3wRGLqFAYPtbOYVfmavR9S/eOJqL8nV8fwqQHwOzxWK4TD+pm7lGvXDIEHTw22BI1jQ
	 +0yG5p5uDgd5pCbflIxcLyJGqKEJXASJFFk1br2mwqFuFWEj89MwgwrpMseD6qbFCxUY1
	 SqJsI7CegEViF527hudfYCClWx9pWPHH/NcL1PUWhM2MYLbS7wysvlspVdiDn3j0P4cBk
	 6XvCXPDtIMFyNHAFQUUwdo+anxBsKnAA3Ic4qy+NTie3cfDF0JQF+EtM453nx8o8/56ra
	 7TZGnpx18kdxwsfZoPhyZCBzLa6Em+eaIyQecUwqoQeTPHvNL+lRyH5NLMa2iLann0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067115;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=K8frtaeVFAYavLiHfT8WZFYkzxGSfMh3wBq0HcWQnF0=;
	b=F2ZS7td4ksnnmoQ4laJRAJFngUmZVqHbGZF3aI3i/slg4TFXCr3sX4xc+O9VsxW1JjDS
	 iZXDmujVGI4qqpuNRhvCKQpNQYYWVnQojov1LSqhAxLAFv9HmNkd3kEJ+H2x+hwcwr8Qq
	 jFprS91e+TVveG8ssFx4RY4B6JQNT36z1dMZ9BD/mbN4XsJO/y9sSIqEGBvGMXJW5yzc5
	 wGgQ3HM9KmW5gwWeH1bAdtccaTNp7IhWMi16OWF8S6MhxgcGD0bR4ZfcPho6f0g97qm81
	 2pZRV5CheN709Kw24ThvIUwjN1xTWNWx9v0uqq5LHC/LLyaQN6Qh46vQezAVEw/7AyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmiTdqyE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BC3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmiTdqyE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797067114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K8frtaeVFAYavLiHfT8WZFYkzxGSfMh3wBq0HcWQnF0=;
	b=YmiTdqyEIfLjWTIUsdj36vDj2CsJmU2BUUC8e1A6XTI5jB8xr1lHeqPpzLng5F4z3f5Q3d
	Nze9SSTEIw874JEAlt/7Zdpl6LJItlOJh/Qp4Sd0clpazOiL/I4lCD6fqBmzNKZolTFa7b
	101+Wc8E/hjD883da9gF5m5DlctHb0g=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-668-W58oi2p7MiORqIEYMyxTKA-1; Sat,
 12 Dec 2026 09:18:27 +0000
X-MC-Unique: W58oi2p7MiORqIEYMyxTKA-1
X-Mimecast-MFC-AGG-ID: W58oi2p7MiORqIEYMyxTKA_1797067104
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 047EB19560B4;
	Sat, 12 Dec 2026 09:18:23 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D55A2180047A;
	Sat, 12 Dec 2026 09:18:15 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	x86@kernel.org,
	Sean Christopherson <seanjc@google.com>,
	Paul Durrant <paul@xen.org>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Juergen Gross <jgross@suse.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Jack Allister <jalliste@amazon.com>,
	Dongli Zhang <dongli.zhang@oracle.com>,
	joe.jin@oracle.com,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v13 01/26] KVM: x86: Improve synchronization in kvm_synchronize_tsc()
Date: Sat, 12 Dec 2026 10:18:13 +0100
Message-ID: <20261212091813.1346141-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-2-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-2-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Wed, 11 Nov 2026 10:08:57 -0800, David Woodhouse wrote:
>  	if (synchronizing &&
>  	    vcpu->arch.virtual_tsc_khz == kvm->arch.last_tsc_khz) {
> -		if (!kvm_check_tsc_unstable()) {
> +		/*
> +		 * If synchronizing, advance the reference point to "now"
> +		 * so the matching window slides forward with each vCPU.
> +		 * Extrapolate from the generation's own origin: 'elapsed'
> +		 * is measured from the most recent write, which lies on
> +		 * the generation's line only for the first matched write.

Ok, the last three lines are the ones that caught me.  Let's
move elapsed just before "u64 tsc_exp":

		u64 tsc_elapsed = nsec_to_cycles(vcpu, kvm->arch.last_tsc_nsec);
		u64 tsc_exp = kvm->arch.last_tsc_write + tsc_elapsed;

and here:

		/*
		 * If synchronizing, advance the reference point to "now"
		 * so the matching window slides forward each time a vCPU
		 * matches the current generation.  
		 */
		u64 tsc_elapsed = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
		u64 tsc_now = kvm->arch.cur_tsc_write + delta;

		offset = kvm->arch.cur_tsc_offset;
		if (kvm_check_tsc_unstable())
			offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, tsc_now);
		matched = true;
		data = tsc_now;

Paolo

> +		 */
> +		u64 delta = nsec_to_cycles(vcpu, ns - kvm->arch.cur_tsc_nsec);
> +
> +		data = kvm->arch.cur_tsc_write + delta;
> +
> +		if (!kvm_check_tsc_unstable())
>  			offset = kvm->arch.cur_tsc_offset;
> -		} else {
> -			u64 delta = nsec_to_cycles(vcpu, elapsed);
> -			data += delta;
> -			offset = kvm_compute_l1_tsc_offset(vcpu, rdtsc(), data);
> -		}
> +		else
> +			offset = kvm_compute_l1_tsc_offset(vcpu, host_tsc, data);
>  		matched = true;
>  	}
>  
> -- 
> 2.43.0

