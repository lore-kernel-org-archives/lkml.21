Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560621;
	b=u0qAIZZoL5SoLmQPZQaASduSKjq6xojCMRb9ZSqb657L/Ebqq1ldwJY8T0e+yw7AxW0f
	 en4CPYGkEKSV1nfm0AEJnckqLWlobeg+629rLp9hXpFqVtqVdvCPPjXLGpq4Qjzlai6kv
	 fRlYNs/PkOnWXqUMta6F7kQJ8l3Skm23My6F3XTcnPGcbAgs9bZpsaDRY3mNj2a8h1UUa
	 gATCtFcoBaj9DNKxgtd2gNMp1OlsY+dOdBg75jd2/c5XYXwEgZTzDB3gEhs347Oa5lk2E
	 2CAgDAteOjDixAybxWf8JKQ+UzEvnetpad3jmgr4AWw/cexvuYArwH8IqWKGT55aUqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560621;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/NhZqqxfAtGscS/TzV3q+bGMufWlA+9vAkmhIHm3AHo=;
	b=2ZZyDu271nWfzioJu3FN51X4WQcxn88K/fvzaH9L4Y5ohbxWZEtINhrmozy5jCi6ZuLe
	 4ziPgaD7wiE7ZIqhPHNWuo9+ThpJ4abFJNIbxESpDk7Q1lYlISqI/xwndtf/ea9csbxq5
	 sHZW04ZUHZq0IZFKp3dY05mkzKMwJupZjWElQB3PbQklw0t9aRqBMruaJG2yuoS0HY9ZA
	 IE9tGiXb8YKHcI3i1D5IPjiDr3BFqBmoq4n+bICs8jnCDl3LtNh13qR+FEmwKJFYsrlnW
	 lArkrI8yDlcFCuJMdaYo7G3G6GMNLcJaf7EotAXx0BIQ5mLGmpI6mcxatvXN+0jhuJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dg+m7cQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD69606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dg+m7cQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81481F000DA;
	Tue, 29 Dec 2026 16:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798560621;
	bh=/NhZqqxfAtGscS/TzV3q+bGMufWlA+9vAkmhIHm3AHo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dg+m7cQUh6htQv9GXQrGJd7CyHCyLGewPm9OZ8pxW2CvoWcjbCn7TjBUsB/wAQtl2
	 xvSpJ6E/5ut599O1Zua9ByvoQm+BUXzW4OhMhvvbCU9GU3EJPqJ46r6wHwVmqhalUy
	 nsrXbWiVGz9MP3QirZ/X1DoN6ZAWq2np0v8fnbqE=
Date: Tue, 29 Dec 2026 17:10:25 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: james@jamessawyer.co.uk
Cc: cve@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH vulns] CVE-2026-157638: add write-up reference
Message-ID: <2026122918-removal-upstairs-f039@gregkh>
References: <20261224-cve-2026-157638-ref-v1-1-684d7c372dcc@jamessawyer.co.uk>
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
In-Reply-To: <20261224-cve-2026-157638-ref-v1-1-684d7c372dcc@jamessawyer.co.uk>

On Thu, Dec 24, 2026 at 01:11:23PM +0000, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> Add the technical write-up by the reporter and author of the fix. It
> covers the cause, lab measurements, fixed versions and mitigations.
> 
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
> I found this issue and wrote the fix. This adds only the .reference file, on
> the assumption that the .json and .mbox are regenerated on your side.
> ---
>  cve/published/2026/CVE-2026-157638.reference | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/cve/published/2026/CVE-2026-157638.reference b/cve/published/2026/CVE-2026-157638.reference
> new file mode 100644
> index 000000000..a884cbc2e
> --- /dev/null
> +++ b/cve/published/2026/CVE-2026-157638.reference
> @@ -0,0 +1 @@
> +https://blog.jamessawyer.co.uk/2026/linux-router-forged-icmp-pmtu-forwarding/
> 
> ---
> base-commit: 88d445ca5b66e92415990a560b1b460677472503
> change-id: 20261224-cve-2026-157638-ref-5dad7808a3a5
> 
> Best regards,
> --  
> James Sawyer <james@jamessawyer.co.uk>
> 
> 
>

Applied, and updated, thanks!

greg k-h
