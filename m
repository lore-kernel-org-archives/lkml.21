Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933916;
	b=zcSsFvvqXC4mkYO0onEkE0RDw7hP4BRwreiH9TRQZqbB92l2PKVj3Wwm7sj/Wh8V8RWu
	 fAAN4rxHgsaNX/rGv8ekIt0XlnGJc9gd9B1c7TVuJDg0T2bb/3zhtmndoCHMRNOeL/uVo
	 IqQvbNKIPmNfrHsvSSlbTVl1S5ZzqAC3fR5oRHF0xSqINwZd4cuFTFaQ8/s8Z4AjBQwNU
	 +ANOC80bI8ls/YycyCjZZFKgU8/Yg6kNQN5j2TZstAf2+th7lwhmnneJYKQq3urAJPlQS
	 YicDPaWQBqGLGmRcSU5iP83OA1ze8PHTAxWsnNY8yKOKmNI0NjCG7hpHIfwKplk062w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933916;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8xFTwxLnJmFMK1+0lR+r7D46J4g2PaZG8LEhl48fMCA=;
	b=RBXJYaGCmyXkKaPBxLUYiHxSHFNXpRyfQ8jZnA+8EHawTN+mIOrwpF/stgSkPVTlaKir
	 R6fq4l0wMtRLLFRlKkgg2G/4zupXQSdegCTFN+gK1/gEQyTXsN88jY7dDIQ/VD7UCB0wj
	 X6t4ORtJtrMduQF+PpadeZ1meLaQ33kKbqKCQCLkj+n21jzNK/I5TsAEB9n/iaY9BZBZb
	 Xzq5T1K6kNMBmLuMtTlXMBkryd3uBx7mCbCmqLCPAiPxNd/8uA/fJ4zMrAStC+lS1TBih
	 7CQ4isLHOwKSaFkD0bJH8N9wx0thzWax5rivSpn1Jjj4VRTbRCElJ5wOlvmDsiIlB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIjM2fJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4FE606A31A;
	Tue, 22 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIjM2fJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E1EA1F000DA;
	Tue, 22 Dec 2026 10:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933916;
	bh=8xFTwxLnJmFMK1+0lR+r7D46J4g2PaZG8LEhl48fMCA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SIjM2fJ4Ia2xUVIAz4/mpRKh7fjfDIgn27LZxYC1Udt9KntI8ggtGQObeOP1s/ZGy
	 04vjAu9WM+Jnt/6nDc2xIwveviwAevIUUZNUnV/lcbNjkeQfxgwK9L6qqImxzVXy4A
	 lpkEPpUaSQqOzkCNW++gxmCm8MlmIRWjw2y4J4ouV/VH3vpggWIT3bz/vE604CPJHV
	 xeTpdgHnv+8fEZljfuzQjkj4ehipJ9KXW5Aa7gFUEPNXvO0M8ztaQ9kDSSwRsD677Y
	 BjTzNyMZPaJE8tl7+tV52VSdwI+Q7IrgAVE1s6IcBL/diCZe5lImlQYP6jEjzMoFJc
	 eV0o/bIuj0zsg==
Date: Tue, 22 Dec 2026 11:05:13 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Han Gao <gaohan@iscas.ac.cn>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	Icenowy Zheng <uwu@icenowy.me>
Subject: Re: [PATCH 01/12] dt-bindings: mailbox: th1520: add compatibles for
 other mboxes
Message-ID: <20261222-vague-black-urchin-de6250@quoll>
References: <20261214-mailbox-th1520-add-a210-v1-0-248d1d2eb083@iscas.ac.cn>
 <20261214-mailbox-th1520-add-a210-v1-1-248d1d2eb083@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-mailbox-th1520-add-a210-v1-1-248d1d2eb083@iscas.ac.cn>

On Mon, Dec 14, 2026 at 02:31:13PM +0800, Icenowy Zheng wrote:
> The TH1520 mailbox has a weird design: for the Nth mailbox, the overall
> interrupt control registers is in the Nth 4K page, and the other 4K
> pages are 3 individual channels, so mailboxes with different ID behave
> differently. Figure 10-1 of the user manual[1] is explaining this
> design.
> 
> As the user manual assigned names for all individual mailboxes, add
> compatible strings for the previously unsupported mailbox with their
> name at the end of the compatible string. The currently supported first
> mailbox, called C910T, has its compatible string kept unchanged for
> compatibility.
> 
> Link: https://git.beagleboard.org/beaglev-ahead/beaglev-ahead/-/raw/main/docs/TH1520%20System%20User%20Manual.pdf [1]
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

So that is a v2. Always version your patches.


>  Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> index 0971fb97896ef..2d548abe8fd6f 100644
> --- a/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/thead,th1520-mbox.yaml
> @@ -17,7 +17,11 @@ maintainers:
>  
>  properties:
>    compatible:
> -    const: thead,th1520-mbox
> +    enum:
> +      - thead,th1520-mbox # C910T
> +      - thead,th1520-mbox-e902
> +      - thead,th1520-mbox-c906
> +      - thead,th1520-mbox-c910r

My previous comments stand - I see no users of it, unless I missed some
code in this patchset (I skimmed briefly). Which patch is the user?


Best regards,
Krzysztof

