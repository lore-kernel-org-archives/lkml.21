Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292993;
	b=J3A1Lybl+wzHKba9UFfVCXmMpb51+hF/tHI+Fi3m6pZTi0ypA4WMmfD7Yb04PfaodLGo
	 eqJ6tv983rNhtefi2XMCi3WrfDOc6nDDK2ERqrZ4G3lX/5JfNhUDRS9hvXHgMCrUMnQT9
	 dxwr+c8yW326K/f3/15zZpwZ8Bab2a4f2g5QoMk4hgkkPXwetCPnB6mXSNzAs89nTnVxO
	 H31+9Z2vTpZA7W3e/sAkPprCl8ca7yph2Xs/Hj+IRPlJF7eh2bC6IV+zl0L4ZjPkk19mH
	 8H2EOUzH70c7V/wKrtMVMQlkg4FzU4AuVCKHDLAMUkvVsrCLdl3bUbpVbXaBMg6m0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=/lU2WRUG1Ir4yC1QthQxOmqN7luOm/XLdgr+RDDEVuU=;
	b=2ytU0a59K2zEsZ6nrgqB2f8U2NUXQtuo30qURGeZzveB05qpoXyNHvRy5ipMR08abtgJ
	 LSwfz3C7k0/O6XgFU+pLI+0uIolGvGbDsf0O2BGCln0ncW15MJDv1e4HmEzYRzww2WRJm
	 S7I8WQuRmLy5Zt6XwAFGs9prgD+0z18a0AfNtsPO0e9hCH23VhqoXPZtwy7MZMC8Z3E+G
	 rFporAYI+Ik7Kma+tYg1jraPy43S5vliwCWGPxJ5HpZM+kfsROGymqPJmYhcHvd4H5Q6P
	 vqrgRXzmvP4yPymLTMICgH+wIqFf8zh67dgtkvOUmbzbNE7Lb0N5Y42NO8CGQ6OK4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FZAHUxed;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 919AB606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 919AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FZAHUxed
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796292991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/lU2WRUG1Ir4yC1QthQxOmqN7luOm/XLdgr+RDDEVuU=;
	b=FZAHUxedGjSCW3WVS941xLUB0Xzre3TLr7PkF1FnzhfuWEi0+NnaFvBctTN6TdpFd4i0Sg
	iBSSEtKezOVkNqHUWqwzbvE97AvnfvpLQALCRp9FK7biNvSEvTsOvHD2+o7NMdmKv0FpGg
	TUcUa24Ib9oCcCkr8J7pQhFUAsQqTbU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-477-rh3TCp0kN_eRqom8OTeyhg-1; Thu,
 3 Dec 2026 10:16:25 +0000
X-MC-Unique: rh3TCp0kN_eRqom8OTeyhg-1
X-Mimecast-MFC-AGG-ID: rh3TCp0kN_eRqom8OTeyhg_1796292984
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A38BE1877EF3;
	Thu,  3 Dec 2026 10:16:23 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id B209830000E8;
	Thu,  3 Dec 2026 10:16:21 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 11:16:23 +0100 (CET)
Date: Thu, 3 Dec 2026 11:16:20 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrea Calabrese <andrea.calabrese@amarulasolutions.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] signal: simplify next_signal()
Message-ID: <axFBdDMEHDH06SEB@redhat.com>
References: <20261201203145.299191-1-bradley.morgan@linux.dev>
 <aw_npjc1o6_J7-Kd@redhat.com>
 <89A26693-0D11-47A3-8F52-371A25E47F36@linux.dev>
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
In-Reply-To: <89A26693-0D11-47A3-8F52-371A25E47F36@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/02, Bradley Morgan wrote:
>
> On 2 December 2026 09:40:54 GMT, Oleg Nesterov <oleg@redhat.com> wrote:
> >
> >But let me ask... Since you simplify this function anyway, perhaps
> >__ffs(x) make more sense than ffz(~x) ?
>
>
> could this be follow up? Or do you want a V2 with this.

Up to you, I won't insist.

Oleg.

