Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070526;
	b=w65oNjGjOBngs+7yO05sLCCPb/Hgh+tX+YH0EdBgF8tsos07QjHuGuFNC5hEcPEuTwBK
	 lqWkxUliCDdOnnJdJtdwAM5DB90BUxATFbWZBcj8nRPRG3Uw3e2SNBBNvf18h+FR/0Cr3
	 dqqklCn+5WzCQ4vdMZvkdtoM5dAgfgic2EF7WpIpKrBU4J9r0FzSRINyMgFv9UJVdXVM6
	 iJV9G4zuv+rhQF023Feocf88wDr/5+OdUr/PpdW6Nj2nDDr4ROj7U1bLj2MM9myDD4tIy
	 rNinXHENNJsD5VLAfbf2fDpV7GCusScdTAhY9mxE8LzPI8x75F8bZt6Bbt7RAcpN5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070526;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=FyH/iywsG8yHO2py4IOY7bW3xzRTM0qyCngXVxA2B1Q=;
	b=xBcp0dvE7p7lZ0ss/lBIu1qyCCdST+E8A+ZSYIco5nCnDxxMwgLTHHF58fuvR8eisOTG
	 oP4CTcMx3Bd/c57dOeXwtlGMbxvHlGiBz3uOezWLqy0Ghf+aNGZK6C+/DniLCZeb1OPND
	 VF15uwz1IhjJXBSg0UxBDuzwR9JECESZlkGSEIwcOq+56tHIKFYlZmeNiSOGrXeEP3T3o
	 HZUrqpceG0aXAwov+W5icxlWbOsWiTmDF1p0ZqDie8qIzNtiH6OsxKYpv717PpuNGDy7S
	 mSFfnKfdz2VbGQydI0qY0gzIAHOGCUCkzCnec+mfcvQ3m1AosL1w+jRajNc+03ZmPAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BQvtn3AM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB9A606A339
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB9A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BQvtn3AM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797070525;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FyH/iywsG8yHO2py4IOY7bW3xzRTM0qyCngXVxA2B1Q=;
	b=BQvtn3AMn9uLZe5mSyo8YQSXVmqoI960bzyS+wk6XxqeFu6QGgKMZhp1IIan8lfLEsFRAN
	hxNHYD/YHidhDUicOxGjHI+53jA2VNa5Swj29BNtcIGqDo4N4SSL6DWyYlBwrctvd2Vhap
	1kGPWAy5a25ZYNeA1tNYPga6vrgYKNU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-463-WGvzMWq2PVmOe-MLMSgDtA-1; Sat,
 12 Dec 2026 10:15:18 +0000
X-MC-Unique: WGvzMWq2PVmOe-MLMSgDtA-1
X-Mimecast-MFC-AGG-ID: WGvzMWq2PVmOe-MLMSgDtA_1797070515
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A63F2195608E;
	Sat, 12 Dec 2026 10:15:14 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EE498421;
	Sat, 12 Dec 2026 10:15:07 +0000 (UTC)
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
Subject: Re: [PATCH v13 10/26] KVM: x86: Re-synchronize TSC after KVM_SET_TSC_KHZ
Date: Sat, 12 Dec 2026 11:15:05 +0100
Message-ID: <20261212101506.1373079-1-pbonzini@redhat.com>
In-Reply-To: <20261111180922.4177927-11-dwmw2@infradead.org>
References: <20261111180922.4177927-1-dwmw2@infradead.org> <20261111180922.4177927-11-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Wed, 11 Nov 2026 10:09:06 -0800, David Woodhouse wrote:
> The arithmetic corners — a tuple sampled just before a sibling opens a
> newer generation, the wrap-safe matching window, the zero clamp for an
> unrun vCPU forced onto a younger generation — are documented where
> they live, in __kvm_synchronize_tsc_at(). The virtual_tsc_mult/shift
> pair is still published non-atomically, exactly as it always was. A
> KVM_GET_CLOCK issued before the resulting masterclock update is
> serviced still returns the correct time: the masterclock snapshot is
> self-consistent, and the ns it yields is independent of the guest
> frequency it encodes.

This is 1000% Claudish.

+	/*
+	 * Setting the current frequency again is a no-op, as documented
+	 * — unconditionally, including a frequency the hardware could
+	 * not honour at vCPU creation (which commits it regardless):
+	 * re-running set_tsc_khz() would turn the documented no-op into
+	 * -EINVAL.
+	 */
+	if (!init && !freq_changed)
+		return 0;
+

And this also makes me want to puke. :(  I cannot even parse it,
sorry I can't be constructive here.  *When* could the frequency
be such that the hardware could not honor it, and what does it
mean to "commit" it?

Paolo

