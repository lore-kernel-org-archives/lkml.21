Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328010;
	b=IEOxK+u2nQEgd32NDAz+64+UWXUdu5adSw9jQlIBNx++qb4HQAvzP5xXjiTHzsZglC4a
	 Ow11S53hJRtVUzxEW7xeJbP8q4UDcYYdtE9K7jjn/gnOXlqtC6KMivjYP1G2RO0RbnZC0
	 NGjQoYVBdm1i1n/qrTNtYGGkRkAqxg2hoeM0s/R6fmbTR5WUfFcpi6HsOWvtzLNdkdoi7
	 M686kObhjhXT8uqYhdKvB4WWXQfHRRxDnooutE6mpStSobu1UKF26Vhh8zQP3M7MlyuvH
	 upeTv7Kf04AmtyKT74xzhVYXINRzH3rf2wLDOG2Bx8foMQZ/QE8dwuIDlw/FXgcUsCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328010;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=U46CyVMhN2JWvxjRx9SDT0AiIUuPqv5zHDGzQDfuD1M=;
	b=KO4PZaNdosSQ5mJzVw1a0bTQ2/2dgyWc2UiQ/BM0hVYNnYmI20AVgA/LTAIxi5QAAa9l
	 6GFkDMFbkKNFNs4Kt/VKcGmT3SdHS9W62jwljSkpGVZNlF8SdepgKwf0m8ZKK6OTo5sJk
	 sG2D892MtsxdjLbjX9lWh71CZ/vT1ntqjI4GV5eU5wg2Uw6mvA+LizfJZv6mIUXCtMwn8
	 uXY9KD3vhasnwfGRHcfXAc8QwYSNnCzBN9RebM+ArdmKQCX17BBH05kNuaOVpqlDNiq3u
	 XtNtqaNwscxdNZctqeGIh193fLXl9X5NQ5a82x+Otm6DCA4hsWTCECi5DOxkNvRn43g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=At2KsW73;
	arc=none smtp.remote-ip=62.149.156.162
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC43E606A69B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC43E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=At2KsW73
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id dP7GxaEAx4cKNdP7HxAr7g; Tue, 15 Dec 2026 10:46:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797328000; bh=G6FJPUzQqCIT81wuc4Awr8kL9jZ6QiHmmT7LDhkMdyM=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=At2KsW73bZCDQmQdaG8EflDC/VLSGAX/BScv2IMHeJuPHtJjoAynn90OUn2jr1Bkd
	 IivfHasNoNN3fi3ozpxlDwoJdORtnP5ioSVCJaKxmXThwQ5LR+g+GGz6aEGeKtly/+
	 jPh+S2/RAkb6Hr5JTLt9Bnsi5TI6oRlsMGcTec3cAeBSmgAvWEy+1e3kZi1c5e9lQk
	 Dh8nUQ0DcdnSnpccD2yoCz+OKFDHJUf0coOOZX5puUHANUXJPNDiNl/jBQDV1G7leN
	 LafcegM0jPMdJ4YNMkNbu8k4Tk7cnO9qpp8Z7woc1lBq5guXfoYeviBOoQlZcsclFq
	 Ynaw9yA3Nmpsw==
Message-ID: <9c348db3-f7ac-45fa-a97d-6bcd1101cd96@enneenne.com>
Date: Tue, 15 Dec 2026 10:46:38 +0100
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
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Content-Language: en-US
To: "Looi, Hong Aun" <hong.aun.looi@intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>, Thomas Gleixner <tglx@kernel.org>,
 "Zage, David" <david.zage@intel.com>,
 "Hall, Christopher S" <christopher.s.hall@intel.com>,
 "Tan, Khai Wen" <khai.wen.tan@intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "Voon, Weifeng" <weifeng.voon@intel.com>,
 KhaiWenTan <khai.wen.tan@linux.intel.com>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <axFPAHmejQCRPzcu@ashevche-desk.local>
 <LVWPR11MB988355BF56204AA2B432DBFB88572@LVWPR11MB9883.namprd11.prod.outlook.com>
 <axaHWzcilGqAK-V-@ashevche-desk.local>
 <LV8PR11MB87721B25FCD4A75600ACF12CBE502@LV8PR11MB8772.namprd11.prod.outlook.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <LV8PR11MB87721B25FCD4A75600ACF12CBE502@LV8PR11MB8772.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfEvSQj3KBp9f7cw4XtFBvs3RW0mzHVkAUihVbyP4kf6Jqc//VQBE60ON2qxD0YcVl+3mxtHF18XWEHCuFf6KrAh5KEmX6ZVR1kmji6zPnGesxVotWFpz
 IgwBV4NqRHbf+jNke5vCNSeJmtbv7h0dqQJacuE1XSpOrGfiCdNVOaRNNnR/lI4HbQ+Rd4Cy5fU5WeFPUG0ZTXUny8fdseCu5vSW0brtDW3Dj+2w7WoL8V9D
 /gKpvqO1j3g12pVHW4rTPwx7ffeyZLJn4pXZ4pnlTz+kc58ZiW1L5FELcwA2Cv/FtMTdE3fQkk2lSsfGxrHU7kuKQLACdVLokHiYNIYG61LWHxKouxyEzhu0
 ovUZo6NZcU65ORGMMZ7YehB54jPxOuRfubjJe/hLmEndlraKw8h0k1KnVCuKAZxGrepfYCIUdmBGkVUp2a0vQMbJmiibr4Fuosv0wKiHu+gp+Ne8XcWw7iAz
 3pV3KJmPcNB88YAbv5Lb9GxuG2bfzTDMYXgsgPJT1IkpJMHBtY6ROKO0bA0PTOI7xXF+KhECOCV1POUU+eWlmBrTCYbfx/CoqEotWfnQN9A8yXZGEr+iATMQ
 qeUWaBWr6qV5zVu+aHhzSz3m

On 14/12/2026 17:36, Looi, Hong Aun wrote:
> Hi Rodolfo,

Hi.

> I'm following up for Weifeng on this four-patch series. Could you
> review the series and let us know if you'd like any changes?

I can't look at it in depth before next week, sorry. :-(

> In particular, does the approach in patch 3 look right to you:
> having a shared parent driver own the TIO registers used by both
> the generator and capture drivers?

It could be fine, as long as the 3/4 commit message explains why it is
needed and the patch contains only the move.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
