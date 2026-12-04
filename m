Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419812;
	b=g598cylEk6oq4xTOdg8zLtFx0ZKZAx2Kms9V1lWAw16W3PvYykS4fLGxgZyOXL6+hwzd
	 A/qKsv48RwEncgyFetr20SDWcePuWzbhRoZB4YNRZLJ5S4uJxMAO+sgtXZm0QxWXarz74
	 BSrNspOMj0nhynXVTdsaqiYCO/ZAMx01jENpWw/H+LK9XgCH9B1MCz3+WAT1cStqpfDGn
	 R1Iqtw36HMPoS0Un4D/EIvaP5Zj9v/e/9r6jnJ8EO9JRJ5NAcSqZm9+aML44grX2PfuwI
	 4Hj+U7GQ9u94c5meFGWFhgEcCkSUJ43VdnZhGdNzSePrLF3xN+I6Iv1r7Xm6XHCbSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419812;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=deJnNmI1JIuRfeRtcee8FWf10FIng/zu7w82+scLOy8=;
	b=KJmiXuZ/Zglv7sEDpuidm7D0e6NKKP30yq+1yGl/NbWrwl9mZUYOUdRwQy02AbY8kIVs
	 QNZDJ8V8cnQuo5AhIXkgDJnTC1lhTLeXMhWB4vzOGlB7rjC2Q30YkE4P517aKTDyPjXW+
	 XfMGvSskoSlcUQead+UgYH73rOQ2gyTjgjjfao4zAXVdyyiKoOdsgFJ4jOtM51f1H+dS5
	 iqUrb6kLfj8KrvRDHMnzZGh8g1L98XmHHKtrBWOy5bq8EC0Rz9uA6zXWR/tfHaNOd8o/I
	 3FZhbXTP/d9p5i05ZzQ6Ky8u5su05Mtx/sbvEUQBl2zfnFW3ZJumwPboPAuQQObj88Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHxOpjwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD0B606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHxOpjwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFBF31F0093B;
	Fri,  4 Dec 2026 21:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419811;
	bh=deJnNmI1JIuRfeRtcee8FWf10FIng/zu7w82+scLOy8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=WHxOpjwx+JdBL2WqGKSMYvFrZvYx2LHaGLVzMzecrDY8d5JQ4ymabWPKaG03mjerq
	 E3mDtEELkxYGhyfI5QG0Ota+saEgDWqI3gOtrEcd7lbkbl3zJhzbGqIOOxH75kl1kN
	 Klr4VD9xCwT/M3AFzkGyB85z8pE5GgumVmSaQyED5jCv/VbfQx5wOXRGd4lc3Kq/9B
	 +dRPY1d9MMnmApJkCfxmbPoRiNvUTJjQa5UpTl688U0ADz6cull9hRTxNRI1XdUbaT
	 2PEKguUpWWNNmDP5fUbueCsuFx/XW2DDIu6MV+2pIWNj/3g6MZrj+rqL0p9jiCGgmE
	 X0YlZm8Q1wvpA==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id E69CAF4006C;
	Fri,  4 Dec 2026 16:30:09 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 16:30:09 -0500
X-ME-Sender: <xms:4TATa6Abhc4vL8j0TMiXCtK8i-q050JPTTyGdc5F1KyHZ_0xn9RztQ>
    <xme:4TATa_VWjZjfm-45FeP8XOqiyE-zsU6d8yYIAy-Q1kK1UAv44FKIJEJ6dRtPDnxPf
    nTrweBDDE0BLHCcwXEGHYGblgBBmqWEluWtsJc8EimDuxjOJT8g1YrT>
X-ME-Proxy-Cause: dmFkZTGp9ztrSqBJftTWb5QybFL5TxjXPiUd3yejfUhI7uxUwDICdskRP2zpEdMoAz20z9
    GDXLochirX+1Axuc0W0dXZYQIMmw9QceyZsjq5L2GXVrygJywnkg0Ry7baHwvdD7eB7CHg
    d1CWg3QNkr587kS43EXVIm8V9i8122bMmILxBDmgExX1Hx+qPnbGtgC7XsilIO8cVnkPGo
    YPnJL7CxyfLoy6zH/CUXdxid/H5fw1+30LKGXy2XBnobOqvmAgVDlSQZxfzhSHB8MDL0XQ
    H6tZon5QU0jzxq2KiD+nqzVD273tdUP6jl1mTocURfNIf/SdFLrGrwYGLs+SK1mu0cKeag
    5sFtjfn2J6YUpHWapUgnf3gg3Pn7CFkEPPJwDo1ruxP3K6Otgen1y5M4mT1zo4ObJNQK7q
    tMmySrcBAVLMkpUINjc0AAguYvViO2AFOGsdjsmK9er+y+VapDrn8p3GNc+Ve9XRYP4fwu
    sB+vq0KWHxGgzTDU/ClAdS/b/MwYQpSefp3oDSDljF/5Gc5Z/Dg6tm5jk2VI5raSBv1sEr
    r1zfX5vRQkKkK8+QPq/dlLH5En6F/20fLQMcZWXv9e/kGueetCsNN3yBzPUA6znq2csEYl
    nHGjOAVkm6KWIPd8SQQez15+q79tsnWHIL4BsiEOX8Rn35pN4Ik4CHM8C+Cw
X-ME-Proxy: <xmx:4TATa29eMXtC1AYZcuzCNq6GJkmZ3Fhd1Pl7gN7G685M4Qd18ZKPAw>
    <xmx:4TATa_wEo0SIHGijEmGL_KuURGxz1eLJnVp8jOsdO7rgcTB_nG-KWQ>
    <xmx:4TATa--d1MIJaSy7XZ6a6gP7bW5M6kgL9zdrL63QET9NDg4VXZw_mg>
    <xmx:4TATa7gIbjf2UQDt9p4muBpOZEKtKK1l_InGM_1_xJAu2bkIBN49Tw>
    <xmx:4TATa4OL-Ncmd10F79VyHf5v1TWCvyjivrIETFi0Gams0WtB8Mw2-DA3>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B5A70700065; Fri,  4 Dec 2026 16:30:09 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhcdI-Rdw43c
Date: Fri, 04 Dec 2026 13:29:49 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Valentin Schneider" <vschneid@redhat.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>
Cc: "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Mel Gorman" <mgorman@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Masahiro Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>,
 "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>,
 "Dan Carpenter" <dan.carpenter@linaro.org>,
 "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Clark Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>,
 "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Dan Beimborn" <Dan.Beimborn@qube-rt.com>,
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>,
 "Linus Torvalds" <torvalds@linuxfoundation.org>
Message-Id: <3df7b49d-5ad0-4ca7-947f-5ac362a96b60@app.fastmail.com>
In-Reply-To: <xhsmhecbwssrx.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
 <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <35f7bf0d-651a-4d90-b0af-b4daa53f1f8a@app.fastmail.com>
 <xhsmh5wxcnetm.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <f41e27af-8db1-4ac9-a4e9-d25c5daa3b33@app.fastmail.com>
 <306681de-7c6b-4a04-bbf8-5a1e2d30cf6f@app.fastmail.com>
 <xhsmhecbwssrx.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Subject: Re: Exact context tracking (Re: [PATCH v10 00/10] x86: Quiesce text_poke()
 IPIs)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 12:19 PM, Valentin Schneider wrote:

>
> Wrt tracking deferred work, playing with the CR3 RMW sequence has made
> me really appreciate having a single, unified & idempotent sequence.
> You don't have to track anything, you don't have to care about nested
> NMIs, you just execute the same thing every time you enter the kernel.

Do make sure you don't miss the speculative fill part: even sticking a
full flush as the first instruction of every single entry may be
insufficient if a kernel page table has been freed in the interim.

--Andy
>
> Yes it's expensive, but if it's limited to NOHZ_FULL CPUs then who cares.
>
> So yeah I'm going back to fiddling with context_tracking, but it'll be a
> bit different than last time.
>
>> --Andy
