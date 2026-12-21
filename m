Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814359;
	b=JRQWfS4qFENxoMxDBpS24GAXY4qAaivrbxf3eZGtpen4zV/OkVrA6tNGWQ0ncXBThoLf
	 ghRm2K1yTA0+6v+p+vpatYl46hEEe36S8fA1eJRc+eDUZVhMTycqk5LjXM21DqQjKLcHJ
	 DhNibKzDK8GYLRRM2DZjHDKes1Np2ynTiFJ/2pJcZSL8hV6ui06bL7d3b422scK9QfELW
	 vTrxsjU5X0Lu4ynWNy5f6oWZ4s6S0O2yqwGstrTCJiCF7VUiznJ4szP+m6WfiOznZoZ2b
	 XQCdofY82Pkoskeuu/ZX5wXkQunP+7X025p9weAQd9Fa/9wRAvYtyRtv/jekJjHmReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814359;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=c2sbW8RyQ9ZvxjwdQNOf+JJwqnYnwxtP1pk954RkuTY=;
	b=N8V4ePao5U/Cv2A8T/LMP+XhnjrFYHcP8BkG28uWLZeRVg2ES4DcV+tz+oMdhtVbPh0k
	 VG/SSpha0d0JOcNVbkbxMNNyAJCnl7f/OvYq4FDhJeBMyj9Ob0iIEMrT+3sBLMSt0Bd+z
	 E5s1oPo0u7tgkoNmSpLZpKY89/skGxSdSTLSUeDf+K4b36rp57Dk3XeyGWX6nkpi/3NdS
	 a5FMIAmeX0+CP1jepz3A4qv5qRs9LImAyb+R/n9jN91nvDyt5wUUlLCF457a3CSKfklEd
	 AhOKI3OtkFe3114JWuVuciCVNYvvJX8Yj5NQCR27cMYe7C0kkPgCAzVOL4QnZ1of4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaKMx5pJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ACE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaKMx5pJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55BA61F000DC
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814359;
	bh=c2sbW8RyQ9ZvxjwdQNOf+JJwqnYnwxtP1pk954RkuTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KaKMx5pJuDQT0dxZW6Sx1Pmo0eFvQB5JUr8iKxlmoGQLY8OLODqCGNG4xfeNazF8e
	 +loaFNENELaMSuDp6812dKPqgCho8Bz7kE+cKKzQ7P8+YhGajL7BAuOhryvirBlCEt
	 ahw9riHRHxKBp121tUlJsrN4H708Sd1h6YFS+ekEvk4pai9upKAYFCO+vi599Q+0TA
	 gYNy8nM8lv5xve04nObT37YKQob32a3go/x+WeTK1YFa7eBQLq9Cn0talNUJ46+sHr
	 6tysLLQJHb1UscQbW9FKt0Ucquncym6d8EuzaY1uy/bKKpfsjk8/nk+ZCSNPuWHxkX
	 aAi1BJkomRwHw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525b413cceso663991466b.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:52:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFo2U5f+mDixddRfaoqKshaQf/C6Ooztq7/io8L+3rvtUi5hkaB5PDpHyuzM2rxF5Euj/FGAfNJBe1tOFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkQwiMv99CnbwX2FCCarRRu99x70t7oK0aU6bmTC0oUlc7D4QA
	wD8pJswEdNWkb652JC7aZqYgdqTz06nvZXmnxHNxc2MwNRdRgbcdnDFvui1AtO9mpCWa5KAllBj
	N2O8KS6ebhXD+mNDNmMd6HxuOY9MGZI0=
X-Received: by 2002:a17:907:a0c9:b0:c55:7bd0:6418 with SMTP id
 a640c23a62f3a-c599c6566cfmr307299166b.22.1797814358003; Sun, 20 Dec 2026
 16:52:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-ksmbd-conn-state-rsp-v7-1-a1773b3e0479@aclaesson.com>
In-Reply-To: <20261218-ksmbd-conn-state-rsp-v7-1-a1773b3e0479@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 21 Dec 2026 09:52:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-+iezgU0NBcGmxwKZV6tmKiwa3B_VL4UtFyqnrgKxHsQ@mail.gmail.com>
X-Gm-Features: Aa3M54qsbV9KLEnlFzZ0AU8eOG3TXjnLGCKFpQUXPlcQnlVDLC3hUO9uV2WICIU
Message-ID: <CAKYAXd-+iezgU0NBcGmxwKZV6tmKiwa3B_VL4UtFyqnrgKxHsQ@mail.gmail.com>
Subject: Re: [PATCH v7] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, linux-cifs@vger.kernel.org, 
	Tom Talpey <tom@talpey.com>, Ian Bridges <icb@fastmail.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> +/*
> + * The connection state stops this request before it is validated. Answer
> + * it with STATUS_CONNECTION_DISCONNECTED.
> + *
> + * A request that is signed or encrypted is validated, and a signed one has
> + * its signature checked, against its session, which must be valid and the
> + * one named in the request. Then the request has used its MessageId, so it
> + * is charged and granted credits like any other request, and the response
> + * is signed, or encrypted by the caller.
> + *
> + * Any other request is not validated and not charged, and its response is
> + * not signed. The response ends the work, so it carries the credits that
> + * the earlier commands of a compound were granted.
> + *
> + * A single request that is signed or encrypted, or whose session requires
> + * signing or encryption, gets no response if it could not be verified. This includes a
> + * SESSION_SETUP, which has no session here. A later command of a compound
> + * is still answered: the previous response already points to a next one,
> + * and dropping the message would also drop the responses to the commands
> + * before it.
> + */
> +static void ksmbd_conn_state_rsp(struct ksmbd_work *work)
> +{
> +       struct ksmbd_conn *conn = work->conn;
> +       struct ksmbd_session *sess = work->sess;
> +       bool signed_req = false, charged = false, verified = false;
> +       struct smb2_hdr *hdr;
> +
> +       if (conn->ops->is_sign_req)
> +               signed_req = conn->ops->is_sign_req(work,
> +                                                   conn->ops->get_cmd_val(work));
> +
> +       /*
> +        * Pairs with smp_store_release() in smb2_sess_setup(): the keys are
> +        * set before the session becomes valid.
> +        */
> +       if (sess && smp_load_acquire(&sess->state) == SMB2_SESSION_VALID &&
> +           (work->encrypted ? sess->enc : signed_req)) {
> +               u64 sess_id;
> +
> +               hdr = ksmbd_req_buf_next(work);
> +               sess_id = le64_to_cpu(hdr->SessionId);
> +               if ((sess_id == sess->id || sess_id == ULLONG_MAX) &&
> +                   !ksmbd_verify_smb_message(work)) {
> +                       charged = true;
> +                       verified = work->encrypted ||
> +                                  conn->ops->check_sign_req(work);
> +               }
> +       }
> +
> +       if (!verified && !work->next_smb2_rcv_hdr_off &&
> +           (signed_req || work->encrypted ||
> +            (sess && smb2_sess_needs_protection(sess))))
> +               work->send_no_response = 1;
> +       else
> +               conn->ops->set_rsp_status(work, STATUS_CONNECTION_DISCONNECTED);
SMB2 CANCEL must not be answered. This path bypasses smb2_cancel() and
pins a reply. Please suppress the response for a standalone CANCEL
here.
> +
> +       if (verified && !work->send_no_response) {
> +               if (!ksmbd_set_failed_rsp_credits(work)) {
> +                       charged = false;
> +               } else {
> +                       verified = false;
> +                       if (!work->next_smb2_rcv_hdr_off)
> +                               work->send_no_response = 1;
> +               }
> +       }
> +       if (charged)
> +               ksmbd_charge_req_credits(work);
> +
> +       if (work->send_no_response || !conn->ops->set_rsp_credits)
> +               return;
> +
> +       smb2_end_compound_rsp(work);
> +       hdr = ksmbd_resp_buf_curr(work);
> +       hdr->CreditRequest = cpu_to_le16(work->credits_granted);
> +       if (verified && !work->encrypted)
> +               conn->ops->set_sign_rsp(work);
> +}
> +
