Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950909;
	b=18lqt5wmMOvbKyftxewhyJ07fz3zTfTqHSJPB+j4rtNZkkNwo7C8eWr1gRxP3VZo2jWa
	 MiTlAMVuc+naq5Z5g4ZSmgqG8c9m3m/S30Xl2KPwiDpd/dJs3Ag9RRjdXdwNxt3kLgIBu
	 eoOQYw6DeKgK7QJ3BsPn7Ij8EO7F72w9E2rHSV/fHFRX6n7w7Caf+6qnHG4OrKodCjUJn
	 J4ytCd+aTMPiycQ/3IlB5QPGvbGQVlL71NmBFwpW3E59ReVFhvqKGClrV5xvxAoQ4rxSe
	 XiLQKqFhD5MLCLFbUcOKKqOUOX7jApqN9j8i70Iv+0sYXg/3VG85KL74UaCifQGZ5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950909;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xu+iK4vECqhyF3iFd7fZzhH2JfgcB8cGMJ7h+krt4uQ=;
	b=HdZWCFU/ybVBv8QAOOe7aUuVDo2Zg/fL8vLfDtlggb4MPqab9OfLqJNEvAhXx4iC0Y56
	 +gBjdMBaJQSGxyhZmIe1+kDAZbBLoVw7KXi77Mb3HI8Aal3R8rTpnGk79Ndb3BnAY6lrF
	 /8z04O82L12VKPFV3YKa8rXf6hx7ME+Myy37wwEoCBaJuzA/8hHIytdGG72/RY16WARxq
	 tp7PC1yl6/S89SG7u/22JLlsBA/zgCGX2UxHWPn122JlNqxQyaGRReeAJMxYzy81HlM1k
	 2UD0mXerD9fpH0/MZsJsBq2O/wE7IaxTTY8OE/jNb02T9kvoIz0pGBgPYkOz2mQ7gyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYa8R+99;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29F2606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYa8R+99
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51D981F000DA;
	Tue, 22 Dec 2026 14:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950908;
	bh=Xu+iK4vECqhyF3iFd7fZzhH2JfgcB8cGMJ7h+krt4uQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dYa8R+99PkL4TQXZuVsNR9Ve4won3dbiBKVvOjU6y0KrJ0m2p4JZ8BmIOsjyXt07D
	 V0K+ujwcDenrjZ4gM7OE/Pd83iuMqus362JNHbPodDpXAUrieXJFt5e6d3vD9xcEIn
	 MBAml2HXFOA7quOiTsSIC7gJ6umwwyXen30y2RkNG+3bBx0hqUJIyMJj/AAbbu9690
	 RzyTttghvhUa8DB+UmizMlEyEaC0QoIF7xabIuTL7jPO30qz1OrSq5vv/+m4SqWuiJ
	 QjTzXZh+tQMonRAYw2ZVNJkuDHzKUH4nd5vKtg/LT1TvDgOSlMkUQGu/AiU9h1+lPM
	 4Qq3IX2X3BLww==
Date: Tue, 22 Dec 2026 09:48:26 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Borislav Petkov <bp@alien8.de>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>, x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Rong Xu <xur@google.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8] x86/mm/64: free the gap between BSS_MAIN and
 BSS_DECRYPTED
Message-ID: <102178c3-3290-4c29-ab51-312539fbbcc5-hamza@kernel.org>
References: <20261124010635.1299890-1-hamzamahfooz@linux.microsoft.com>
 <20261209204853.GCaxm-tQya4Ee5wPd5@fat_crate.local>
 <b1ae93d9-b293-4413-9cd0-dfb909900901@amd.com>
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
In-Reply-To: <b1ae93d9-b293-4413-9cd0-dfb909900901@amd.com>

Hi Boris,

On Mon, Dec 14, 2026 at 04:59:29PM -0600, Tom Lendacky wrote:
> > isn't your SME "cleanup" removing all that code along with the BSS_DECRYPTED
> > gunk? :)
> 
> No, the BSS_DECRYPTED section is used by SEV guests not the hypervisor.
> 

Since BSS_DECRYPTED will be around for the foreseeable future, what do
you feel is the path forward here?

> Thanks,
> Tom
> 
