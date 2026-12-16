Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441389;
	b=UyF/drKPOp1+LKW98K83wkPZXjsIj2BOf3SQNb1jnr92G2tPMCWX8dRMvu8ylj/c918z
	 n7U42bSkhuauNsutugs8bwn+1QHvukXlsOviSO1W+HKhjomnJ4lxJGgOBQ5QzFWWbvecI
	 AhhGR7mc8RAs4DgaTqx3J5HSlVo1zVtHuKdZWmkXmPxkaXVaWEpgNhVNN0VdASSltA0ql
	 1CRBIQIUEAHEGwFsSNYl5l6IAl4zqFsbW1/xanfXzWTZvMJv5TQlM/JUch96BvwpshKIE
	 DOiEtMPCNfWCuebel3AjBcJTKH0xVbewZwC5JnOgEYPApAsZItkXL8+4pw2D1rRhFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441389;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
	b=OHrepZzR6l0xUtMEF9XS/9196RADjyZP9kYpz6n2/EXX6OFeY4DoNsDPsstYkJ2dwR9d
	 HwMgx1wRqZLEmKZizCxqlElkXqxIpqGThKEu/pnMGFQLuLssBzHgl7q8P+g6vqB1s6j/A
	 R17Swe+CqCBcWlT5Ek3YDQYS5wGLr8Ynw6/S/PDqTUNh/cnFuHTx2c6hidBYqkrH2r32E
	 68U9V2tdiWZOFcJ2QMjo06R3QEHQBveta0CkH8xtpuFJjSU1rWuvq2a6n9C3kID+P3cER
	 EUkDqhLXds2e7lZvvS5dL8cZP9aNmPDCzkaWx6BXjjG4syYKw5OR+wZg/IczuyJwMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O7MZoZyr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rbcrWbaC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139C6606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139C6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O7MZoZyr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rbcrWbaC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797441384;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
	b=O7MZoZyrUIqygaCkI7RUT2AUobRJeK7MSGHoEO9LJV/+72LdPmpe8vnvsyaofptgWGf6SC
	BizIMahYllqPhtstK0+DuMqYcdXlxw63HQPkbarCVF5QyvO/x07/Fy6bzvjQh215H6Xw+y
	JX9M/8PUbbJRwNO0m7OyjypMmNTDAFw=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-122-K5Wb_BbJOTivfDFQXZuTEQ-1; Wed, 16 Dec 2026 17:15:51 +0000
X-MC-Unique: K5Wb_BbJOTivfDFQXZuTEQ-1
X-Mimecast-MFC-AGG-ID: K5Wb_BbJOTivfDFQXZuTEQ_1797441346
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so281796085a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797441346; x=1798046146; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
        b=rbcrWbaCvZ4soAX5hCL489dNBbmtYuqq8eIsmFaL0w9gwfLrKhrXcqDSCx1rDn8OUI
         Sh5hM9ZJD/aqbHoEHR6a7W1MTCiJkN1tMKjhyy2cwX8H8F8ZZmwZDscdiOngh2iIW6Nk
         daf3wmGRVBwMz3tJEFLno6YhZo+UtWENnEf+iNsGGpLQfkC6vVjQu0D14CaVBasBpEZ4
         lBAZDQEojqP7qV0JMcfyRZoonL+vrDttQSZHr5WvcrmQwVWjcCkdQRbjyhQN2FSX87z/
         sAwFP833LqKqc1+NRGbK4NtHJEJ3Zd46D3+EarcA5rrqrxD59223qYpGspCrQ3hptIk8
         cZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441346; x=1798046146;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
        b=BYFmjpZ24CNBrSfFRVQP5M2qydPHQbhK0kMgR+s96jM9PHf/Zm4vMCdzbspDv6J07L
         uKgKo23tT4keNTmUnuOcIG9mNaGTahlLbY8sErfn21eDtRhPBaUt9sU4cZYykdFkTN7u
         ib/TGPX58rSjXuIW0FtERHyu2JGh6kFhoedYviX2c6hhVoYDekoC5x93sbGsEDL33uur
         KtiuPS2zdf8Ch/mBo/UQBYpYH/swuddZeJmYh2eeg/XB7RcmybQLNilruu4xpVA/T0BG
         Snu4EGKC8eXtNdf1mZpOcrLtN6L4DP12Krev6CWq+2A9tn/Rn3jCuQg1Nqn7NEOruIJR
         awow==
X-Forwarded-Encrypted: i=1; AL+hErEw0TiSPs4+Z5sf38FMcyDFHkzKKwYEkO90P44Uc7WwDnpwhdl9lwf2ku9nfInAmw9dio60DmFdLgTDuXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrU5/DYE+w42c5P69zSgz5Qp1aixou4HXg5bJDWPqDITp1WsyS
	1u/c9/oHY5guXEuZs4OE7fhNYgNlHxGcFaGkBpSc73/vPiex2WReSeJZgGYtq6DfX8w99bTx9EE
	0pKsVkVd3Aox6FrMAk8QOf/bTvNa14QH5uDHWr4zA9XzGA0OfOBB4sqHQNWrqLBZ2BA==
X-Gm-Gg: AZFdTZejb/6W9dJLRrAPMxXiIKWQCpyLDbxzo9c/1MmeFGg4eTKVpU3K/stZy0J1m2P
	Zy934+7YM1QdhTP5SN8wMVi29elfa4kG2ydWDeDR0ka8XCEcURSpw6Gr2eFIxN/d8QAVTojLK8m
	gIkMYJR75KuKX9R4T2NKOL6IdRQubeqUtCESx7xzcT1ZjqJovp1yHCYhJdgj7f5yOuny5YuM32G
	JyGlsmk3eK/05Ofqmd+ejqqdQSrCkvoVn0I2t73o9wsLL+Z4W+ODr9fScPPKghxIPWRXOfjbq2p
	SsE3OVdcuI6OMjdBkCnq+7p9e2anaHTuaLN4e5924igTHDSDlk6BViJ9NKLLgynqdwCwcETZAiD
	VDyTMKX8+bQf1QNbE2KncM0h06YCxwbLrmAVaPGaraPRdJ5uC1FH5FZA05F3IGxd2xMmkSUN3re
	eggNVrnuP1q8O4Tp+Pc56xRKwv4t2dg84SJSJoqlI499FD9/ae3Y5fGnk/Dbg+pz7FezYtS5ziL
	mwiUk9Y7g==
X-Received: by 2002:a05:620a:31a6:b0:94a:b3de:28b7 with SMTP id af79cd13be357-94d807173dbmr586187085a.53.1797441345702;
        Wed, 16 Dec 2026 09:15:45 -0800 (PST)
X-Received: by 2002:a05:620a:31a6:b0:94a:b3de:28b7 with SMTP id af79cd13be357-94d807173dbmr586176185a.53.1797441345067;
        Wed, 16 Dec 2026 09:15:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb77cc8sm220081185a.27.2026.12.16.09.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:15:44 -0800 (PST)
Message-ID: <70dbe66e8a2ccee42853099e414aa8072636b47a.camel@redhat.com>
Subject: Re: [PATCH v2] scsi: scsi_debug: Reject FORMAT MEDIUM on non-tape
 devices
From: Laurence Oberman <loberman@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>, Zhao Gongyi
 <zhaogongyi@bytedance.com>, 	mkp@kernel.org
Cc: James.Bottomley@HansenPartnership.com, Kai.Makisara@kolumbus.fi, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 16 Dec 2026 12:15:43 -0500
In-Reply-To: <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
References: <20261216035824.85032-1-zhaogongyi@bytedance.com>
	 <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 08:33 -0800, Bart Van Assche wrote:
> On 12/16/26 11:58 AM, Zhao Gongyi wrote:
> =C2=A0> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.=
c
> =C2=A0> index c5c4312e23aac..fa2dbbd48dfbe 100644
> =C2=A0> --- a/drivers/scsi/scsi_debug.c
> =C2=A0> +++ b/drivers/scsi/scsi_debug.c
> =C2=A0> @@ -3719,6 +3719,10 @@ static int resp_format_medium(struct
> scsi_cmnd=20
> *scp,
> =C2=A0>=C2=A0=C2=A0	int res =3D 0;
> =C2=A0>=C2=A0=C2=A0	unsigned char *cmd =3D scp->cmnd;
> =C2=A0>
> =C2=A0> +	if (scp->device->type !=3D TYPE_TAPE) {
> =C2=A0> +		mk_sense_invalid_opcode(scp);
> =C2=A0> +		return check_condition_result;
> =C2=A0> +	}
> =C2=A0>=C2=A0=C2=A0	if (cmd[2] > 2) {
> =C2=A0>=C2=A0=C2=A0		mk_sense_invalid_fld(scp, SDEB_IN_DATA, 2, -1);
> =C2=A0>=C2=A0=C2=A0		return check_condition_result;
>=20
> Limiting this check to resp_format_medium() leaves the root cause in
> scsi_debug_queuecommand() unfixed: when oip->num_attached =3D=3D 0,
> scsi_debug_queuecommand() still skips checking (devsel & oip-
> >devsel).
>=20
> As a result, the other DS_SSC leaf entries in opcode_info_arr[] are
> still dispatched on non-tape devices (where devip->tape_blocks[0] is
> NULL and devip->tape_eop[0] is 0), and three of them still hit NULL
> pointer dereferences:
>=20
> - WRITE FILEMARKS(6) (0x10) in resp_write_filemarks(): tape_eop[0] -
> 1
> =C2=A0=C2=A0 underflows to UINT_MAX, so (devip->tape_blocks[partition] + =
pos)-
> >fl_size
> =C2=A0=C2=A0 dereferences NULL (both when count > 0 and when count =3D=3D=
 0).
> - SPACE(6) (0x11) in resp_space(): blp =3D devip-
> >tape_blocks[partition] + pos
> =C2=A0=C2=A0 is NULL and blp->fl_size is dereferenced for code 0 (count >=
 0),
> =C2=A0=C2=A0 code 1 (count > 0), and code 3 (EOD).
> - ERASE(6) (0x19) in resp_erase(): blp =3D devip-
> >tape_blocks[partition] + pos
> =C2=A0=C2=A0 is NULL and blp->fl_size =3D TAPE_BLOCK_EOD_FLAG dereference=
s NULL.
>=20
> In addition, READ BLOCK LIMITS(6) (0x05), LOCATE(10) (0x2b), and
> REWIND (0x01) are still accepted on non-tape devices, and DS_NO_SSC
> leaf
> commands (e.g. READ CAPACITY(10), UNMAP, COMPARE AND WRITE, ATOMIC
> WRITE(16), and WRITE SCATTERED(16)) are still accepted on tapes, even
> though resp_rsup_opcodes() already filters leaf entries via oip-
> >devsel.
>=20
> Your v1 patch hit a LOG SENSE failure on tape drives only because
> SDEB_I_LOG_SENSE (0x4d) in opcode_info_arr[] was given DS_NO_SSC by
> commit eaa326f5a8e8 ("scsi: scsi_debug: Enable different command
> definitions for different device types"), even though LOG SENSE is
> also
> valid for tape devices (which currently causes REPORT SUPPORTED
> OPERATION CODES to omit 0x4d on tapes as well).
>=20
> For v3, could you please:
> 1. Restore the (devsel & oip->devsel) =3D=3D 0 check for leaf entries in
> =C2=A0=C2=A0=C2=A0 scsi_debug_queuecommand().
> 2. Change SDEB_I_LOG_SENSE in opcode_info_arr[] from DS_NO_SSC to
> DS_ALL
> =C2=A0=C2=A0=C2=A0 (and check whether SDEB_I_WRITE_BUFFER should also be =
DS_ALL).
> 3. Point the Fixes tag to commit eaa326f5a8e8 ("scsi: scsi_debug:
> =C2=A0=C2=A0=C2=A0 Enable different command definitions for different dev=
ice
> types").
>=20
> Thanks,
>=20
> Bart.

Hello

Agree with Bart that this belongs in scsi_debug_queuecommand() and not
in the individual resp_* handlers.

On WRITE BUFFER, yes, from the tape side it should be DS_ALL. It is an
SPC command and is how tape drive firmware is downloaded.
resp_write_buffer() only sets unit attentions, so there is nothing
disk specific in it. It works on an emulated tape today only because
the leaf check is missing, so restoring the check without changing the
mask would regress it.

I looked at the other DS_NO_SSC leaf entries, and LOG SENSE and
WRITE BUFFER are the only two I see that need to change for tape.

Please copy me on v3 and I will test it with ptype=3D1.

Regards
Laurence
