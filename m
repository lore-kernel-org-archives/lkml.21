Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962567;
	b=eVjzROh5YPY8UfD5x13myftRhNDHWuFNWi+BeMw7okdyyFcDuVpe5eDEg0yY+YuTq2fs
	 Bx8GBvtI27zRTsmsJvNuqYJaAtMxN78jBfM3Iu1sxXsfb/VrJ+zabU8oD4Zl5sUxwekVr
	 bzD8kmybiWLPCl7UdphE06JzykrVNYS/LLLjhTVYyjssx07Gdi/LCFrIJvAPNqlnYvHcR
	 k2BaQp+GSDj3agO/2tvSmbHByCAe30zY51oPBOY3HVy9hxII5sZE5ACeozO1Q4IXDPIBW
	 7kCP8Fu5ah8dEvAWjBP4zbgks6qHQB66WLE4uhonhczMJL/QwaqpmwgPKPw8mOt63sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962567;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u1EzgeXb9pXUy4b41fHTjyupz8etw3HP6zW6A2APDg4=;
	b=Cwj1R76SnIrZKcyFuExU3mHqfFYsKdwXXM9p58Phqhx9sOUMH4oUEo8/eEwzUsACKWot
	 mZcQCZyWPFMMcRIEflKcWc5h7aQkYulBcKCxWPTws/qFjh/OQ7xOYx+binO70rSmOO6mi
	 54cZa4rDSeKN0l4Na0UtzD7ScVqOLzzlmSQtHdcp5lJvxO312ONSY+yEboFXaUP8kzIK9
	 3Pn2SNTPrU1XhjeBUtIWP8R/wELuQXY7uu4z9DpesU+npe6X4DcQvrMclHI8ZEUb95s5x
	 JBvDafhbUwhCD6ThXjQiB/jlfK1lf0cCG/+0Li0F+yZFhPzCrGxLbjGRmW3C3OVdKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVsDstST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE40606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVsDstST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470DF1F000D9
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962567;
	bh=u1EzgeXb9pXUy4b41fHTjyupz8etw3HP6zW6A2APDg4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fVsDstSTnE3T5WmVkSGth9PsXEhxXkn8U1H2NHqX/3rjAC1bFxeAmoCSnKQnwI2g0
	 Zi1FGT6glfPRZKoAx+P+2JHgb8L2yToKml3aWn4047PQiPkOBoF1Ny2FusCuF9bicg
	 iB+sx66eID1aBsyMYnUCCsnMr62n3ainrowLCLxyiN8CNoUXIwx15sWE8+VER1FeUX
	 fnDJ6zL5oiCk0ONe1cyxXJUh74jKqOsjxzdOKVySFjpmh0mq8C+uSQq6KIdUOCVihf
	 GxiWFlVU25gxcSh2WQlVpBKNOIf+8KBZudixbYM89nljYxojgrizRP4Ey+1pWFyZZ3
	 jy3FQEkYsHHWg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id C78DE198003A;
	Tue, 22 Dec 2026 13:02:45 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 13:02:45 -0500
X-ME-Sender: <xms:Rbsqa91yeAbCPB2V5MiY4xBuSDlfAfgODGG9o8CsrflknyBpkamosw>
    <xme:Rbsqa-GTIPeJuEFF1agGbnMqmT-P_x5Kr6fuazj-1ZZpBcRHYP3P2VEQJVnAK7K8j
    z8BcpblYleQBkjY9UV1x_b_d4UfRASrNCzAQgVxDr9CTERdLGMpXg8>
X-ME-Received: <xmr:Rbsqa0irZReU6xcjBPU-lRnAO6xTtNebVjwEeucgk6LGp1bPpNRyLbv4_pAZx_JreVi1>
X-ME-Proxy-Cause: dmFkZTEHe/Tn4FWJgxt1afY3gdc79gE1O0Rr09duQ3sDx7AMNYh/bh1tFfeTcVapAZUaXg
    8AwJKsklQSFLHWCECQa/VB/PcnbK215uSbHFtEXyEhXRhC73pBpxr1qnoSnuJ5nhtQqTlU
    FHvi0f9Vdl9eN7U0vQi0Oy+MRveGTAd5wiVfwjsCLOlnx4X0CzWwtvlEUzQWlg+t+Ojp/M
    jtt2thHRbzQETvIZ0DaZuYRAwQ+fqPMR6AQtUgwT4TqyGQV72Jh7EwdYDSXejy/KK6OG9T
    /dlHYE8lFu8vjSGhYDn22S6+OLxOstiaWny0fwZK/G+WKWc/0bURNQoUWtGe/XKeonm3Jp
    MqOoAE4eWZL+a4Qy/3pOacDbOs/dxTwpZ3t65X14kkWFDIaWtvDlki0qiycoAJSPHM39nU
    HVLRd2DbczDMLBedGblG/+ReIAXqAIsceCn3DNZaOsZPEy+hJieVKyFSEH9xF2twFRrnET
    N2ZBsxjqSqhebj5PauOmOUO4L1/V4964ctCKxtfBzjLOxOaY2o4rEVuDfHFquw7aJZPGuJ
    fY5drmbs3SWAwiodjo9nAlfYGn3xu7KIJxoE4Pt6E8YeN9vPdMEXM+XVEzvOt9Ywltp70E
    SlhV1b6U9TuiU8F0vdyZQ0hTdZJ2tYujhriaAvYexqSSFMwc1eVqPZATeg7A
X-ME-Proxy: <xmx:Rbsqa5CbRIXG32dCTtPS4_jy8EAphY5a6HbKVuzUz5mbjTU_Vov71w>
    <xmx:Rbsqa-TsfC2ST2vr_VOZyETS9lIdscRNV6Kd7AjAUyHMEtb3Zymybw>
    <xmx:Rbsqa2WV6edaFUg5XEJqsvX7Ed-NhIWVa9nSOMMd7EoxEmxogWaKbg>
    <xmx:Rbsqa_cu53CN0laVbQB0qtjoIYXxBp3MgXdV1HBcDIyn42eyjLVHXg>
    <xmx:Rbsqa6Ke4VFJpNd-P6l4nQCqtTET7LDaMwkBFgV51PoTpa6nHZIQqrHk>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 13:02:43 -0500 (EST)
Message-ID: <f95b3457-bed0-4604-ba9f-d79b87f2083b@kernel.org>
Date: Tue, 22 Dec 2026 19:02:42 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the tty tree with the driver-core
 tree
To: Nathan Chancellor <nathan@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Greg KH <greg@kroah.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Markus Probst <markus.probst@posteo.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>
References: <axwLU9vcC7BlIzTi@sirena.org.uk>
 <DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.org> <20261222173614.GA3797562@ax162>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261222173614.GA3797562@ax162>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 6:36 PM, Nathan Chancellor wrote:
> Applying this resolves it for me.
> 
> diff --git a/rust/kernel/serdev.rs b/rust/kernel/serdev.rs
> index 74a7fbbd4968..c60a2e9d4738 100644
> --- a/rust/kernel/serdev.rs
> +++ b/rust/kernel/serdev.rs
> @@ -76,6 +76,7 @@ unsafe fn register(
>          unsafe {
>              (*sdrv.get()).driver.name = name.as_char_ptr();
>              (*sdrv.get()).probe = Some(Self::probe_callback);
> +            (*sdrv.get()).remove = Some(Self::remove_callback);
>              (*sdrv.get()).driver.of_match_table = of_table;
>              (*sdrv.get()).driver.acpi_match_table = acpi_table;
>          }
Yes, this is correct.

Thanks,
Danilo
