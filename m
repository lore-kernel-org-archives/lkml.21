Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996378;
	b=CbU7clpCSQjusQfI2eQM8ef8gXlz2uI/vBjRielgrfSZQMj7dnfOOJCSs06roAcDzPVZ
	 ggVCoFh0SiIt7cAX6faxhKmresUhcKfFARxM7V3Hdct5sanhZTvtl/tzN0OgAFqAwwrG5
	 O24P3RW3AkOzVG7iD8T13h/5ROi2L3ZozlYgbDru9upk1rotiybJDw+t7Wqn6wQebX5yH
	 kxzXHsYHG47yS9/Fw8xqO2bhCd7cDM0QXFaWn73A5XTF7cN6iKQoh278U6QO4BOR591mJ
	 kUfjgFrsae8iPC78u90fLpUAMBCY8QLGwWw57IOnB5XvIcq2/wVHVJ210DlGMhH9piQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996378;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=HsDB06eRsT0idUlpl6P9leyk1LoySckX634zd2WvfAs=;
	b=rltH+CWUhgtEoGwQGAHLRAl/Pb/zfkAW2hUz91i/xtvEXpnOjfyO6bsTa89Bx2f8c8An
	 SB3TCS1Dq49d7uI5XFXbYRw2WhEhGXWigXan+hcGWhdnwd3IPsuhYXYABCRU+vM2osNIW
	 oBB7j/ZLgLNPcWnymmu0nGvXAY+Cnf1OWFdBsCOa2pq+Ga/S9OA/5lJnTePfg8sN8CZP+
	 AflPJfZJdDIIR5lZRklwEHiZq6lhaJg3A4D8V0H8HcwMs+ZgGPpkIPZ3iSJOw3o1JrFB2
	 4w0q6z+cKhhEJ5ezbAycXZngAf6VrEWztfdKw7OJzLh1kulgx6Mp2rORpmfpUtl2z2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFmH+MO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3656606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFmH+MO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9057C1F00A06;
	Fri, 11 Dec 2026 13:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996378;
	bh=HsDB06eRsT0idUlpl6P9leyk1LoySckX634zd2WvfAs=;
	h=Date:From:To:Cc:Subject:References;
	b=JFmH+MO3fd9gvqn2vBLa2c7zegfzrLMcOLP/UtEaP/RhfnYmwArY8fMD+MJ1eO090
	 EZ8RQi7JlSbFT44kgOZr6wFHN/8zN5g9LnmejLAs/TbAM3v3oZ+iFJG9OqMJ67J3Js
	 oil64ns14oAZT3G2rSzssIm1UowA8LMR+HEGLkz1vE0M62EmB2uJRfxlJqaeUl267R
	 5YIZg2OYvZrRXlnS+WNTz2yA6NMAb7cbr3aa0iswuZVtsOdNl+Z6MenTisRKJS+yDz
	 3Q/miu0vZNxiK7g+3Z0H7uHnX6rbG6K2dTy3pIMmt50H9gKVQVQ8WI0sNkYKp5OsrJ
	 eZwGU7t5deshw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xc0qX-00000006ieh-3hu1;
	Fri, 11 Dec 2026 08:39:37 -0500
Message-ID: <20261211133937.691907977@kernel.org>
User-Agent: quilt/0.69
Date: Fri, 11 Dec 2026 08:39:20 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-next][PATCH 2/2] tracing/histograms: Drop stale absolute timestamp note from docs
References: <20261211133918.315084579@kernel.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

Since commit b94bc80df648 ("tracing: Use a no_filter_buffering_ref to
stop using the filter buffer") stopped using absolute timestamp for the
histograms, the paragraph about timestamps has been stale. Update it.

Link: https://patch.msgid.link/20261126213743.3044079-3-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 Documentation/trace/histogram.rst | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/Documentation/trace/histogram.rst b/Documentation/trace/histogram.rst
index 97b67f05f5ea..9b301b86a4df 100644
--- a/Documentation/trace/histogram.rst
+++ b/Documentation/trace/histogram.rst
@@ -1676,12 +1676,11 @@ features have been added to the hist trigger support:
 
 A note on inter-event timestamps: If common_timestamp is used in a
 histogram, the trace buffer is automatically switched over to using
-absolute timestamps and the "global" trace clock, in order to avoid
-bogus timestamp differences with other clocks that aren't coherent
-across CPUs.  This can be overridden by specifying one of the other
-trace clocks instead, using the "clock=XXX" hist trigger attribute,
-where XXX is any of the clocks listed in the tracing/trace_clock
-pseudo-file.
+the "global" trace clock, in order to avoid bogus timestamp
+differences with other clocks that aren't coherent across CPUs. This
+can be overridden by specifying one of the other trace clocks instead,
+using the "clock=XXX" hist trigger attribute, where XXX is any of the
+clocks listed in the tracing/trace_clock pseudo-file.
 
 These features are described in more detail in the following sections.
 
-- 
2.53.0
