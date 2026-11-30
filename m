Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060711;
	b=M3W+BizJqY+WCBIqsE604vNQf36yDh5JCBLPGlTiu80d+qTqaOSW+hkIbzGkSbUvxEa6
	 zBVy82ETgc+IMIgOiOFf/+5wjhKY5AwB0b12cfrR0fFlRl3xHZ3lk68Vr2pXv3ecQ6nd7
	 wheMzzKJUgmRwlI40BOQ1/8h55rLGxEJI2+bFUq60Ntbawrx48WbeF54WqNwPs7dmxEtl
	 5hSJGBOFmqXH3IdAvcZlOMnZTehjwrH7lZuAC2/wEHJQd51//JoWIB0RT0EvNRBr9saAM
	 0PXCF1pQBqy+JhxY60VX78xfJDdEj1oDxie2W3/YgvGXOcmRrYRKGr8iXjd5POlPGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060711;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=EhevmirBERAw7KsfNHUFOCu8CzAjD+giDaMMHWb8eJ4=;
	b=VUWw+9uuJFJ3Rcs/mk4mDGXOvvcBg04aHFXfB0IlucZwBF2ioPA8r8GL/6xsvtLkpmcs
	 Oo0tQ69nDVnCJNKnxhiqEk4Pruj83IWryo9liUBrgZxQKPRj897XWrIAr1yfLatCb1tIf
	 e2fQ752UAMF1S6iikjomjy1Mrfni9W5xMKavrsYdG1NSOdw02Jr14lyX+/5s2hFLW42BP
	 SgV5NlrTdiWqnGc3zvY49qdRAs2+U9wCAoBwyNSMH0+k6GY3s75uzNpTuxynz7p1Dvl0K
	 C5dRVuRVh9ICZ7NCY/3qW6m5x9bzQ3ngYQlqyIYmhEbDC+HVHDXo6KR/uw4RNRcmU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RDThhsDd;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CC0606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CC0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RDThhsDd
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F380D160B8A;
	Mon, 30 Nov 2026 17:44:59 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 2AEFC2000F;
	Mon, 30 Nov 2026 17:44:48 +0000 (UTC)
Date: Mon, 30 Nov 2026 12:44:46 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov
 <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark Williams
 <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair Podemsky
 <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner
 <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, Dan Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Message-ID: <20261130124446.72136a89@gandalf.local.home>
In-Reply-To: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
	<bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: yx4xaomqrd4psdbmca43oxqk14pap8r4
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 2AEFC2000F
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/MQwgt+HGu83HOqUabO4h9qL9JzH7m7aw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=EhevmirBERAw7KsfNHUFOCu8CzAjD+giDaMMHWb8eJ4=; b=RDThhsDdfC3q/P/Dc/XukxkQZgM/TXP0MQYaPQ/KmzHArPpO9KXLHKZ/fBVFH+1tbRuT+xyII3JvUrCNWiiYbVg0yWCS4MeTPv2S6ShtqHIVi3YUJVPbyvqyQ+vP2dRQPB515/x09AA4cefFOV/sKCLSLq0WxuxebAfrf1gNDfw=
X-HE-Tag: 1796060688-604276
X-HE-Meta: U2FsdGVkX1/5LRc6e2cNqiTpED1ZQCnHf65bHi9RbnJfaKHgqR3ZrFvLsNZgphiPSGk5vS+JbQrgMAWnxhMkBcBVDcSQooXK1voFjjXSjB2uHCbh5Ee8ijhnmVL8J94ix5aP7ODi2egk7UqssHl39mzVsIe0IF6Q3S2PqDu3AYp/wYbtyJWGMVh/cURiUJnbo4JUsvDPrwOvrbmJS1XlzH8Utswgf4khxd0h0zQBdTrCkg/glOPqVjWsouM1j3Y7+1pWCFGSaP0t7b79iy61cKvd65AnMrxVbgq9B0RYlA0IcKhTfY4PeaoI15fXEemQxI0xEtxeM1wnFQ5/relPqrBgHTRwA30A

On Mon, 30 Nov 2026 09:31:55 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 11/27/26 12:12, Valentin Schneider wrote:
> > So yeah, thoughts welcome here!  
> 
> My first thought is that it's not worth it. Want to skip text patching
> IPIs? Get a Meltdown-free CPU.

Hmm, how does that help?

-- Steve
