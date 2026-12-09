Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800288;
	b=AleD8bS4vMZwbo88dQPeOjjLSrUkSgNZruzB2GQ8/20+3ZHJGM6Df5OJioIZV8KcdeVb
	 MAl5/Ds/VnXxiiPWnsaiQd2D+YUBmP1xkcKL434EoaBRWtJZQ/l9C2iwa2075l5gJrYtG
	 Mu0Zy2baUI2/8CawAb2X6chNVb2fhH6wc5aJaf9sr5C5pvPOjk9cf2CVupil3+likVU/c
	 ccxk1MSbIuFq8aSvyxoclaCFZ42kzTw6May3DqHu0uCG8RQT17vsAOivyZK5NnzSsqdOu
	 UCBGaMf67eVeXEsXgAqmFzor9SyaenP2HTRrJNaX4lQI502IjDFPdC0Q5fNaoT8C06A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800288;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:References:X-Mailer:
	 Content-Transfer-Encoding:From:Subject:Date:To:In-Reply-To:
	 X-Original-From:Content-Type:Cc:Message-Id:X-Lms-Return-Path;
	bh=gQ+BT5Kg9iwsJyGIM2NqVLWQLKMVO5ABnxg9PNatGok=;
	b=qETEc353Gkz6WtePEc+sNnlfUKKcw54ziQAaAcu3WEIk0vwmFk34GrKjNmaZ3qWN9n+Y
	 sd/VdEpTTQA6rhULNXDsFo3506qT/bZ6dsj1RdzHdLkGdXrFUUJw/s19dBXjURdJxPzHm
	 8XM0q1r/lyQnmZo/KF7xUm0VjcT0Xg4cW540nmxJzr6x1uDtLMtiQAnfnucomOx9+5PKF
	 iDFrmOMM9k8XBIt5viorAk9TE6IbUfqhXuISvHTdf7YaF1mKZNByzdL5TtsA3t6oEhUVr
	 1SuWi07MwMSgPuur7L6FkgXLxWjMeRwOyVZP+N5NyTsPZv2+tofdpGiaYKSoneTFm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ifVZ2XMp;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09AC606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09AC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ifVZ2XMp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796800280; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=gQ+BT5Kg9iwsJyGIM2NqVLWQLKMVO5ABnxg9PNatGok=;
 b=ifVZ2XMpZpV25rYai8J3vPm6r8sz9JoxhYl2dxCE62Dl9eVxB6eZtUdQI5Nt6+Ub+FH4rf
 ccBF9n6/ydIjV1B1O+/MzjSXbu7bpYBgJuGvDMLR4LIj0sV+Q/EOAvGanH6fl5kWnHtQan
 rgaAXhGMHMqmxTCr/8OJpLJuoN/YhIhJVEzEkgyU6d9ELFsBLsYs68D4gXdKipKVTZ/1CR
 +du9uAkYL4HUMvCe2Irdd4sfKGLgVosUjr2AkReNYUESlSI0B5FJ3hRWNvguN8/ee6wKB/
 80d7+tKQej6zMopObQJVityPq5PObN/K14EVHCS0JEvNcmBN9xV+vNPzpwxBZA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208050852.1806859-1-jiangtianfeng@linux.alibaba.com> <axgEoCtyWRrknX_Y@mail.minyard.net>
X-Mailer: Apple Mail (2.3864.600.51.1.1)
Content-Transfer-Encoding: quoted-printable
From: "Jian Zhang" <zhangjian.3032@bytedance.com>
Subject: Re: [Openipmi-developer] [PATCH] ipmi: ssif_bmc: Fix response loss on empty read polling
Date: Wed, 9 Dec 2026 15:10:55 +0800
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
In-Reply-To: <axgEoCtyWRrknX_Y@mail.minyard.net>
X-Original-From: Jian Zhang <zhangjian.3032@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Chuong Tran" <chuong@os.amperecomputing.com>, <corey@minyard.net>, 
	"Quan Nguyen" <quan@os.amperecomputing.com>, 
	<openipmi-developer@lists.sourceforge.net>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <DA1D572C-B15E-41E8-9C33-BC769BFC9DC2@bytedance.com>
X-Lms-Return-Path: <lba+26b18ff17+15dd1a+vger.kernel.org+zhangjian.3032@bytedance.com>

Hi Jiangtian,

> 2026=E5=B9=B412=E6=9C=888=E6=97=A5 21:22=EF=BC=8CCorey Minyard <corey@min=
yard.net> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> On Tue, Dec 08, 2026 at 01:08:52PM +0800, Jiangtian Feng wrote:
>> A host may start polling for a response before userspace has queued one.
>> on_read_requested_event() currently enters SSIF_RES_SENDING even when
>> response_in_progress is false. If userspace queues the response before t=
he
>> empty poll's STOP arrives, on_stop_event() mistakes that STOP for comple=
tion

The state-machine change makes sense to me, but I have a question about the=
 event sequence that triggers this race.

At this point, response_in_progress is false, and on_read_requested_event()=
 returns a byte count of zero.=20
My understanding of the SSIF specification is that the BMC should NACK the =
read portion of the SMBus transfer
when no response data is available.=20
I would therefore expect the read to be rejected before reaching this callb=
ack.

Could you clarify how I2C_SLAVE_READ_REQUESTED is reported in this situatio=
n?=20
Does the controller invoke the callback before deciding whether to NACK the=
 read?

Jian.


>> of the new response and calls complete_response(), dropping the response=
.
>> Subsequent polling can then return no data for the rest of the host retr=
y
>> window.
>=20
> This looks correct to me.  Adding the original authors for review, and ad=
ding
> linux-kernel list.
>=20
> This is in my queue for next release.
>=20
> Thanks,
>=20
> -corey
>=20
>>=20
>> Only enter SSIF_RES_SENDING when a response is actually pending. Empty p=
olls
>> remain in SSIF_SMBUS_CMD, or enter SSIF_ABORTING if READ_PROCESSED is
>> reported, so their STOP no longer completes an unrelated response queued=
 by
>> userspace in the meantime.
>>=20
>> Add two KUnit regression tests for empty polls with and without
>> READ_PROCESSED. Both verify that the response survives the delayed STOP,
>> can be returned by the next poll, and completes normally. Without this
>> change, both tests observe response_in_progress=3Dfalse and response.len=
=3D0,
>> and the next poll returns no data.
>>=20
>> Fixes: dd2bc5cc9e25 ("ipmi: ssif_bmc: Add SSIF BMC driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
>> ---
>> drivers/char/ipmi/ssif_bmc.c | 85 +++++++++++++++++++++++++++++++++++-
>> 1 file changed, 84 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/char/ipmi/ssif_bmc.c b/drivers/char/ipmi/ssif_bmc.c
>> index 545c9cb78ed1..11e0c53e8c8e 100644
>> --- a/drivers/char/ipmi/ssif_bmc.c
>> +++ b/drivers/char/ipmi/ssif_bmc.c
>> @@ -634,7 +634,7 @@ static void on_read_requested_event(struct ssif_bmc_=
ctx *ssif_bmc, u8 *val)
>>=20
>> if (ssif_bmc->aborting)
>> ssif_bmc->state =3D SSIF_ABORTING;
>> - else
>> + else if (ssif_bmc->response_in_progress)
>> ssif_bmc->state =3D SSIF_RES_SENDING;
>> }
>>=20
>> @@ -1233,6 +1233,87 @@ static void ssif_bmc_test_timeout_interrupt_allow=
s_retry(struct kunit *test)
>> KUNIT_EXPECT_EQ(test, ssif_bmc->request.payload[0], 0x22);
>> }
>>=20
>> +static void
>> +ssif_bmc_test_early_poll_response_race(struct kunit *test, bool read_pr=
ocessed)
>> +{
>> + struct ssif_bmc_test_ctx *test_ctx =3D test->priv;
>> + struct ssif_bmc_ctx *ssif_bmc =3D &test_ctx->ssif_bmc;
>> + u8 value =3D 0xff;
>> +
>> + ssif_bmc_test_singlepart_req(test);
>> + ssif_bmc->request_available =3D false;
>> + ssif_bmc->is_singlepart_read =3D true;
>> +
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_REQUESTED,
>> + GET_8BIT_ADDR(test_ctx->client.addr)), -EBUSY);
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_RECEIVED,
>> + SSIF_IPMI_SINGLEPART_READ), -EBUSY);
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_REQUESTED,
>> +    &value), -EBUSY);
>> + KUNIT_ASSERT_EQ(test, value, 0);
>> + KUNIT_ASSERT_FALSE(test, ssif_bmc->response_in_progress);
>> +
>> + if (read_processed) {
>> + value =3D 0xff;
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event_val(test_ctx,
>> +    I2C_SLAVE_READ_PROCESSED,
>> +    &value), -EBUSY);
>> + KUNIT_ASSERT_EQ(test, value, 0);
>> + }
>> +
>> + /* The old poll is still active when userspace queues the new response=
. */
>> + timer_delete_sync(&ssif_bmc->response_timer);
>> + ssif_bmc->response_timer_inited =3D false;
>> + ssif_bmc->response.len =3D 1;
>> + ssif_bmc->response.payload[0] =3D 0x66;
>> + ssif_bmc->response_in_progress =3D true;
>> + ssif_bmc->busy =3D false;
>> +
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_STOP, 0), 0);
>> + KUNIT_EXPECT_EQ(test, ssif_bmc->state, SSIF_READY);
>> + KUNIT_EXPECT_FALSE(test, ssif_bmc->aborting);
>> + KUNIT_EXPECT_TRUE(test, ssif_bmc->response_in_progress);
>> + KUNIT_EXPECT_EQ(test, ssif_bmc->response.len, 1);
>> + KUNIT_EXPECT_EQ(test, ssif_bmc->response.payload[0], 0x66);
>> +
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_REQUESTED,
>> + GET_8BIT_ADDR(test_ctx->client.addr)), 0);
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_RECEIVED,
>> + SSIF_IPMI_SINGLEPART_READ), 0);
>> + value =3D 0xff;
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_REQUESTED,
>> +    &value), 0);
>> + KUNIT_EXPECT_EQ(test, value, 1);
>> +
>> + value =3D 0xff;
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_PROCESSED,
>> +    &value), 0);
>> + KUNIT_EXPECT_EQ(test, value, 0x66);
>> + KUNIT_ASSERT_EQ(test,
>> + ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_STOP, 0), 0);
>> + KUNIT_EXPECT_FALSE(test, ssif_bmc->response_in_progress);
>> + KUNIT_EXPECT_EQ(test, ssif_bmc->response.len, 0);
>> +}
>> +
>> +static void ssif_bmc_test_early_poll_late_stop(struct kunit *test)
>> +{
>> + ssif_bmc_test_early_poll_response_race(test, false);
>> +}
>> +
>> +static void ssif_bmc_test_early_read_processed_late_stop(struct kunit *=
test)
>> +{
>> + ssif_bmc_test_early_poll_response_race(test, true);
>> +}
>> +
>> static struct kunit_case ssif_bmc_test_cases[] =3D {
>> KUNIT_CASE(ssif_bmc_test_singlepart_req),
>> KUNIT_CASE(ssif_bmc_test_restart_write_without_stop),
>> @@ -1243,6 +1324,8 @@ static struct kunit_case ssif_bmc_test_cases[] =3D=
 {
>> KUNIT_CASE(ssif_bmc_test_write_interrupts_response_send),
>> KUNIT_CASE(ssif_bmc_test_write_interrupts_response_sending),
>> KUNIT_CASE(ssif_bmc_test_timeout_interrupt_allows_retry),
>> + KUNIT_CASE(ssif_bmc_test_early_poll_late_stop),
>> + KUNIT_CASE(ssif_bmc_test_early_read_processed_late_stop),
>> {}
>> };
>>=20
>=20
>=20
> _______________________________________________
> Openipmi-developer mailing list
> Openipmi-developer@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/openipmi-developer
